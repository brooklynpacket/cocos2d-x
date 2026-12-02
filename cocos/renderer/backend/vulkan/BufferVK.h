/****************************************************************************
 Vulkan backend: vertex and index buffers.

 Same semantics as the Metal backend: a DYNAMIC buffer has one copy per
 frame in flight (plus one) and moves to the next copy on its first update
 in a frame, so the CPU never writes memory the GPU may still be reading
 from an earlier frame. Updating the same region twice within one frame
 overwrites it for every draw in that frame, as on Metal; the Renderer
 avoids this by appending batches at increasing offsets.

 A STATIC buffer has a single copy but can still be updated (DrawNode,
 ParticleBatchNode, CameraBackgroundColorBrush...). While a frame that used
 it may still be on the GPU, an update is not written into the buffer from
 the CPU: the data goes to staging memory and is copied in by the frame's
 upload command buffer, after a barrier that waits for those earlier reads.
 Updates to a buffer no queued frame uses are written directly.
 ****************************************************************************/
#pragma once

#include "../Buffer.h"
#include "MemoryVK.h"

#include <vector>

CC_BACKEND_BEGIN

class DeviceVK;

class BufferVK : public Buffer
{
public:
    BufferVK(DeviceVK* device, std::size_t size, BufferType type, BufferUsage usage);
    ~BufferVK() override;

    void updateData(void* data, std::size_t size) override;
    void updateSubData(void* data, std::size_t offset, std::size_t size) override;
    void usingDefaultStoredData(bool needDefaultStoredData) override {}

    VkBuffer getVkBuffer() const { return _copies.empty() ? VK_NULL_HANDLE : _copies[_current].buffer; }
    /** Called when a draw in the current frame binds this buffer. */
    void markUsed(uint64_t frameSerial) { _lastGpuUseFrame = frameSerial; }

private:
    struct Copy
    {
        VkBuffer buffer = VK_NULL_HANDLE;
        AllocationVK allocation;
    };
    void beginWrite();
    bool mayBeInUseByGPU() const;
    bool writeStaged(const void* data, std::size_t offset, std::size_t size);

    DeviceVK* _device = nullptr;
    std::vector<Copy> _copies;
    size_t _current = 0;
    uint64_t _lastWriteFrame = 0;
    // Last frame that read (bound) or wrote (staged copy) the buffer on the
    // GPU; 0 if none.
    uint64_t _lastGpuUseFrame = 0;
};

CC_BACKEND_END
