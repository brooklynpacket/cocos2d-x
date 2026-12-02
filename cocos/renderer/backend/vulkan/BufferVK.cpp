/****************************************************************************
 Vulkan backend: vertex and index buffers.
 ****************************************************************************/
#include "BufferVK.h"
#include "DeviceVK.h"

#include <cstring>

CC_BACKEND_BEGIN

BufferVK::BufferVK(DeviceVK* device, std::size_t size, BufferType type, BufferUsage usage)
: Buffer(size, type, usage)
, _device(device)
{
    size_t copies = usage == BufferUsage::DYNAMIC ? DeviceVK::kFramesInFlight + 1 : 1;
    VkBufferCreateInfo info{ VK_STRUCTURE_TYPE_BUFFER_CREATE_INFO };
    info.size = size > 0 ? size : 4;
    info.usage = type == BufferType::INDEX ? VK_BUFFER_USAGE_INDEX_BUFFER_BIT : VK_BUFFER_USAGE_VERTEX_BUFFER_BIT;
    if (copies == 1)
        info.usage |= VK_BUFFER_USAGE_TRANSFER_DST_BIT; // staged updates (writeStaged)
    info.sharingMode = VK_SHARING_MODE_EXCLUSIVE;

    VkDevice vk = device->getDevice();
    for (size_t i = 0; i < copies; ++i)
    {
        Copy copy;
        if (vkCreateBuffer(vk, &info, nullptr, &copy.buffer) != VK_SUCCESS)
            break;
        VkMemoryRequirements req;
        vkGetBufferMemoryRequirements(vk, copy.buffer, &req);
        // Mobile GPUs share memory with the CPU, so host-visible buffers cost
        // nothing extra to read and avoid staging copies.
        if (!device->getMemory().allocate(req, true, copy.allocation) || !copy.allocation.mapped)
        {
            vkDestroyBuffer(vk, copy.buffer, nullptr);
            VK_LOGE("failed to allocate %zu byte buffer", size);
            break;
        }
        vkBindBufferMemory(vk, copy.buffer, copy.allocation.memory, copy.allocation.offset);
        memset(copy.allocation.mapped, 0, size);
        _copies.push_back(copy);
    }
}

BufferVK::~BufferVK()
{
    VkDevice vk = _device->getDevice();
    MemoryAllocatorVK* memory = &_device->getMemory();
    std::vector<Copy> copies = std::move(_copies);
    _device->deferDestroy([vk, memory, copies]() mutable {
        for (auto& copy : copies)
        {
            vkDestroyBuffer(vk, copy.buffer, nullptr);
            memory->free(copy.allocation);
        }
    });
}

void BufferVK::beginWrite()
{
    if (_copies.size() > 1 && _lastWriteFrame != _device->getFrameSerial())
    {
        _current = (_current + 1) % _copies.size();
        _lastWriteFrame = _device->getFrameSerial();
    }
}

// Frame N has finished on the GPU once frame N + kFramesInFlight is being
// recorded: beginFrameResources waited for its fence before reusing its slot.
bool BufferVK::mayBeInUseByGPU() const
{
    return _lastGpuUseFrame != 0 && _lastGpuUseFrame + DeviceVK::kFramesInFlight > _device->getFrameSerial();
}

// Copies data into the buffer on the GPU, ordered after every earlier read
// or staged write of it and before the current frame's draws.
bool BufferVK::writeStaged(const void* data, std::size_t offset, std::size_t size)
{
    DeviceVK::TransientAllocation staging;
    if (!_device->allocateStaging(size, 4, staging))
        return false;
    memcpy(staging.mapped, data, size);

    VkBuffer buffer = _copies[_current].buffer;
    VkCommandBuffer cb = _device->getUploadCommandBuffer();
    VkBufferMemoryBarrier barrier{ VK_STRUCTURE_TYPE_BUFFER_MEMORY_BARRIER };
    barrier.srcQueueFamilyIndex = VK_QUEUE_FAMILY_IGNORED;
    barrier.dstQueueFamilyIndex = VK_QUEUE_FAMILY_IGNORED;
    barrier.buffer = buffer;
    barrier.offset = 0;
    barrier.size = VK_WHOLE_SIZE;

    // Earlier frames' vertex/index reads and staged writes before this write.
    barrier.srcAccessMask = VK_ACCESS_TRANSFER_WRITE_BIT;
    barrier.dstAccessMask = VK_ACCESS_TRANSFER_WRITE_BIT;
    vkCmdPipelineBarrier(cb, VK_PIPELINE_STAGE_VERTEX_INPUT_BIT | VK_PIPELINE_STAGE_TRANSFER_BIT, VK_PIPELINE_STAGE_TRANSFER_BIT,
                         0, 0, nullptr, 1, &barrier, 0, nullptr);

    VkBufferCopy region{ staging.offset, (VkDeviceSize)offset, (VkDeviceSize)size };
    vkCmdCopyBuffer(cb, staging.buffer, buffer, 1, &region);

    // This write before the current and later frames' vertex/index reads.
    barrier.srcAccessMask = VK_ACCESS_TRANSFER_WRITE_BIT;
    barrier.dstAccessMask = VK_ACCESS_VERTEX_ATTRIBUTE_READ_BIT | VK_ACCESS_INDEX_READ_BIT;
    vkCmdPipelineBarrier(cb, VK_PIPELINE_STAGE_TRANSFER_BIT, VK_PIPELINE_STAGE_VERTEX_INPUT_BIT,
                         0, 0, nullptr, 1, &barrier, 0, nullptr);

    // The copy runs on the GPU in this frame; later CPU writes must wait for it.
    _lastGpuUseFrame = _device->getFrameSerial();
    return true;
}

void BufferVK::updateData(void* data, std::size_t size)
{
    updateSubData(data, 0, size);
}

void BufferVK::updateSubData(void* data, std::size_t offset, std::size_t size)
{
    if (_copies.empty() || !data || size == 0)
        return;
    if (offset + size > _size)
    {
        VK_LOGE("buffer update out of range: %zu + %zu > %zu", offset, size, _size);
        if (offset >= _size)
            return;
        size = _size - offset;
    }
    // A single-copy (STATIC) buffer cannot be renamed, so if a queued frame
    // may still read it, write it on the GPU instead.
    if (_copies.size() == 1 && mayBeInUseByGPU())
    {
        if (writeStaged(data, offset, size))
            return;
        VK_LOGW("out of staging memory for %zu byte buffer update; writing in place", size);
    }
    beginWrite();
    memcpy((char*)_copies[_current].allocation.mapped + offset, data, size);
}

CC_BACKEND_END
