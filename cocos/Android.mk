LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := cc_core

LOCAL_MODULE_FILENAME := libcc_core

LOCAL_ARM_MODE := arm

ifeq ($(TARGET_ARCH_ABI),armeabi-v7a)
MATHNEONFILE := math/MathUtil.cpp.neon
else
MATHNEONFILE := math/MathUtil.cpp
endif

#turn off thumb for extra speed
LOCAL_ARM_MODE := arm

LOCAL_SRC_FILES := \
cocos2d.cpp \
2d/CCAction.cpp \
2d/CCActionCamera.cpp \
2d/CCActionCatmullRom.cpp \
2d/CCActionEase.cpp \
2d/CCActionGrid.cpp \
2d/CCActionGrid3D.cpp \
2d/CCActionInstant.cpp \
2d/CCActionInterval.cpp \
2d/CCActionManager.cpp \
2d/CCActionPageTurn3D.cpp \
2d/CCActionProgressTimer.cpp \
2d/CCActionTiledGrid.cpp \
2d/CCActionTween.cpp \
2d/CCAnimation.cpp \
2d/CCAnimationCache.cpp \
2d/CCAtlasNode.cpp \
2d/CCAutoPolygon.cpp \
2d/CCCamera.cpp \
2d/CCCameraBackgroundBrush.cpp \
2d/CCClippingNode.cpp \
2d/CCClippingRectangleNode.cpp \
2d/CCComponent.cpp \
2d/CCComponentContainer.cpp \
2d/CCDrawNode.cpp \
2d/CCFastTMXLayer.cpp \
2d/CCFastTMXTiledMap.cpp \
2d/CCFont.cpp \
2d/CCFontAtlas.cpp \
2d/CCFontAtlasCache.cpp \
2d/CCFontCharMap.cpp \
2d/CCFontFNT.cpp \
2d/CCFontFreeType.cpp \
2d/CCGrid.cpp \
2d/CCLabel.cpp \
2d/CCLabelAtlas.cpp \
2d/CCLabelTextFormatter.cpp \
2d/CCLayer.cpp \
2d/CCLight.cpp \
2d/CCMenu.cpp \
2d/CCMenuItem.cpp \
2d/CCMotionStreak.cpp \
2d/CCNode.cpp \
2d/CCNodeGrid.cpp \
2d/CCParallaxNode.cpp \
2d/CCParticleBatchNode.cpp \
2d/CCParticleExamples.cpp \
2d/CCParticleSystem.cpp \
2d/CCParticleSystemQuad.cpp \
2d/CCProgressTimer.cpp \
2d/CCProtectedNode.cpp \
2d/CCRenderTexture.cpp \
2d/CCScene.cpp \
2d/CCSprite.cpp \
2d/CCSpriteBatchNode.cpp \
2d/CCSpriteFrame.cpp \
2d/CCSpriteFrameCache.cpp \
2d/CCTMXLayer.cpp \
2d/CCTMXObjectGroup.cpp \
2d/CCTMXTiledMap.cpp \
2d/CCTMXXMLParser.cpp \
2d/CCTextFieldTTF.cpp \
2d/CCTileMapAtlas.cpp \
2d/CCTransition.cpp \
2d/CCTransitionPageTurn.cpp \
2d/CCTransitionProgress.cpp \
2d/CCTweenFunction.cpp \
3d/CCFrustum.cpp \
3d/CCPlane.cpp \
platform/CCDataManager.cpp \
platform/CCFileUtils.cpp \
platform/CCGLView.cpp \
platform/CCImage.cpp \
platform/CCSAXParser.cpp \
$(MATHNEONFILE) \
math/CCAffineTransform.cpp \
math/CCGeometry.cpp \
math/CCVertex.cpp \
math/Mat4.cpp \
math/Quaternion.cpp \
math/TransformUtils.cpp \
math/Vec2.cpp \
math/Vec3.cpp \
math/Vec4.cpp \
base/CCAsyncTaskPool.cpp \
base/CCAutoreleasePool.cpp \
base/CCConfiguration.cpp \
base/CCConsole.cpp \
base/CCController-android.cpp \
base/CCController.cpp \
base/CCData.cpp \
base/CCDirector.cpp \
base/CCEvent.cpp \
base/CCEventAcceleration.cpp \
base/CCEventController.cpp \
base/CCEventCustom.cpp \
base/CCEventDispatcher.cpp \
base/CCEventFocus.cpp \
base/CCEventKeyboard.cpp \
base/CCEventListener.cpp \
base/CCEventListenerAcceleration.cpp \
base/CCEventListenerController.cpp \
base/CCEventListenerCustom.cpp \
base/CCEventListenerFocus.cpp \
base/CCEventListenerKeyboard.cpp \
base/CCEventListenerMouse.cpp \
base/CCEventListenerTouch.cpp \
base/CCEventMouse.cpp \
base/CCEventTouch.cpp \
base/CCIMEDispatcher.cpp \
base/CCNS.cpp \
base/CCNinePatchImageParser.cpp \
base/CCProfiling.cpp \
base/CCProperties.cpp \
base/CCRef.cpp \
base/CCScheduler.cpp \
base/CCScriptSupport.cpp \
base/CCStencilStateManager.cpp \
base/CCTouch.cpp \
base/CCUserDefault-android.cpp \
base/CCUserDefault.cpp \
base/CCValue.cpp \
base/ObjectFactory.cpp \
base/TGAlib.cpp \
base/ZipUtils.cpp \
base/atitc.cpp \
base/base64.cpp \
base/ccCArray.cpp \
base/ccFPSImages.c \
base/ccRandom.cpp \
base/ccTypes.cpp \
base/ccUTF8.cpp \
base/ccUtils.cpp \
base/etc1.cpp \
base/pvr.cpp \
base/s3tc.cpp \
renderer/CCCallbackCommand.cpp \
renderer/CCCustomCommand.cpp \
renderer/CCGroupCommand.cpp \
renderer/CCMaterial.cpp \
renderer/CCMeshCommand.cpp \
renderer/CCPass.cpp \
renderer/CCQuadCommand.cpp \
renderer/CCRenderCommand.cpp \
renderer/CCRenderState.cpp \
renderer/CCRenderer.cpp \
renderer/CCTechnique.cpp \
renderer/CCTexture2D.cpp \
renderer/CCTextureAtlas.cpp \
renderer/CCTextureCache.cpp \
renderer/CCTextureCube.cpp \
renderer/CCTextureUtils.cpp \
renderer/CCTrianglesCommand.cpp \
renderer/ccShaders.cpp \
renderer/backend/CommandBuffer.cpp \
renderer/backend/DepthStencilState.cpp \
renderer/backend/Device.cpp \
renderer/backend/Program.cpp \
renderer/backend/ProgramCache.cpp \
renderer/backend/ProgramState.cpp \
renderer/backend/RenderPassDescriptor.cpp \
renderer/backend/ShaderCache.cpp \
renderer/backend/ShaderModule.cpp \
renderer/backend/Texture.cpp \
renderer/backend/Types.cpp \
renderer/backend/VertexLayout.cpp \
renderer/backend/opengl/BufferGL.cpp \
renderer/backend/opengl/CommandBufferGL.cpp \
renderer/backend/opengl/DepthStencilStateGL.cpp \
renderer/backend/opengl/DeviceGL.cpp \
renderer/backend/opengl/DeviceInfoGL.cpp \
renderer/backend/opengl/ProgramGL.cpp \
renderer/backend/opengl/RenderPipelineGL.cpp \
renderer/backend/opengl/ShaderModuleGL.cpp \
renderer/backend/opengl/TextureGL.cpp \
renderer/backend/opengl/UtilsGL.cpp \
physics/CCPhysicsBody.cpp \
physics/CCPhysicsContact.cpp \
physics/CCPhysicsJoint.cpp \
physics/CCPhysicsShape.cpp \
physics/CCPhysicsWorld.cpp \
physics3d/CCPhysics3D.cpp \
physics3d/CCPhysics3DWorld.cpp \
physics3d/CCPhysics3DComponent.cpp \
physics3d/CCPhysics3DDebugDrawer.cpp \
physics3d/CCPhysics3DObject.cpp \
physics3d/CCPhysics3DShape.cpp \
physics3d/CCPhysicsSprite3D.cpp \
physics3d/CCPhysics3DConstraint.cpp \
navmesh/CCNavMesh.cpp \
navmesh/CCNavMeshAgent.cpp \
navmesh/CCNavMeshDebugDraw.cpp \
navmesh/CCNavMeshObstacle.cpp \
navmesh/CCNavMeshUtils.cpp \
../external/ConvertUTF/ConvertUTFWrapper.cpp \
../external/ConvertUTF/ConvertUTF.c \
../external/md5/md5.c \
../external/tinyxml2/tinyxml2.cpp \
../external/unzip/ioapi_mem.cpp \
../external/unzip/ioapi.cpp \
../external/unzip/unzip.cpp \
../external/edtaa3func/edtaa3func.cpp \
../external/xxhash/xxhash.c \
../external/poly2tri/common/shapes.cc \
../external/poly2tri/sweep/advancing_front.cc \
../external/poly2tri/sweep/cdt.cc \
../external/poly2tri/sweep/sweep_context.cc \
../external/poly2tri/sweep/sweep.cc \
../external/clipper/clipper.cpp


LOCAL_EXPORT_C_INCLUDES := $(LOCAL_PATH) \
                    $(LOCAL_PATH)/. \
                    $(LOCAL_PATH)/.. \
                    $(LOCAL_PATH)/renderer/ \
                    $(LOCAL_PATH)/renderer/backend \
                    $(LOCAL_PATH)/../external \
                    $(LOCAL_PATH)/../external/tinyxml2 \
                    $(LOCAL_PATH)/../external/unzip \
                    $(LOCAL_PATH)/../external/chipmunk/include/chipmunk \
                    $(LOCAL_PATH)/../external/bullet/include/bullet \
                    $(LOCAL_PATH)/../external/xxhash \
                    $(LOCAL_PATH)/../external/nslog \
                    $(LOCAL_PATH)/../external/poly2tri \
                    $(LOCAL_PATH)/../external/poly2tri/common \
                    $(LOCAL_PATH)/../external/poly2tri/sweep \
                    $(LOCAL_PATH)/../external/clipper \
                    $(LOCAL_PATH)/../external/uv/include

LOCAL_C_INCLUDES := $(LOCAL_PATH) \
                    $(LOCAL_PATH)/platform \
                    $(LOCAL_PATH)/../external \
                    $(LOCAL_PATH)/../external/tinyxml2 \
                    $(LOCAL_PATH)/../external/unzip \
                    $(LOCAL_PATH)/../external/chipmunk/include/chipmunk \
                    $(LOCAL_PATH)/../external/bullet/include/bullet \
                    $(LOCAL_PATH)/../external/edtaa3func \
                    $(LOCAL_PATH)/../external/xxhash \
                    $(LOCAL_PATH)/../external/ConvertUTF \
                    $(LOCAL_PATH)/../external/nslog \
                    $(LOCAL_PATH)/../external/poly2tri \
                    $(LOCAL_PATH)/../external/poly2tri/common \
                    $(LOCAL_PATH)/../external/poly2tri/sweep \
                    $(LOCAL_PATH)/../external/clipper \
                    $(LOCAL_PATH)/../external/uv/include

LOCAL_EXPORT_LDLIBS := -lGLESv2 \
                       -llog \
                       -lz \
                       -landroid \
					    -latomic

LOCAL_STATIC_LIBRARIES := ext_freetype2
LOCAL_STATIC_LIBRARIES += ext_png
LOCAL_STATIC_LIBRARIES += ext_jpeg
LOCAL_STATIC_LIBRARIES += ext_webp
LOCAL_STATIC_LIBRARIES += ext_chipmunk 
LOCAL_STATIC_LIBRARIES += ext_zlib
LOCAL_STATIC_LIBRARIES += ext_ssl
LOCAL_STATIC_LIBRARIES += ext_recast
LOCAL_STATIC_LIBRARIES += ext_bullet

LOCAL_WHOLE_STATIC_LIBRARIES := ccandroid
LOCAL_WHOLE_STATIC_LIBRARIES += cpufeatures

# define the macro to compile through support/zip_support/ioapi.c
LOCAL_CFLAGS   :=  -DUSE_FILE32API
LOCAL_CFLAGS   +=  -fexceptions

# Issues #9968
#ifeq ($(TARGET_ARCH_ABI),armeabi-v7a)
#    LOCAL_CFLAGS += -DHAVE_NEON=1
#endif

LOCAL_CPPFLAGS := -Wno-deprecated-declarations
LOCAL_EXPORT_CFLAGS   := -DUSE_FILE32API
LOCAL_EXPORT_CPPFLAGS := -Wno-deprecated-declarations

# Vulkan backend. Build OpenGL ES only with CC_DISABLE_VULKAN := 1 (in
# Application.mk, or ndk-build CC_DISABLE_VULKAN=1): that leaves out the
# backend, libvulkan and glslang, and defines CC_DISABLE_VULKAN so
# CCPlatformConfig.h does not define CC_USE_VULKAN. platform/android/Android.mk
# applies the same define to the JNI sources.
ifeq ($(CC_DISABLE_VULKAN),1)
LOCAL_CFLAGS += -DCC_DISABLE_VULKAN
LOCAL_EXPORT_CFLAGS += -DCC_DISABLE_VULKAN
else
LOCAL_SRC_FILES += \
renderer/backend/vulkan/BufferVK.cpp \
renderer/backend/vulkan/CommandBufferVK.cpp \
renderer/backend/vulkan/DeviceInfoVK.cpp \
renderer/backend/vulkan/DeviceVK.cpp \
renderer/backend/vulkan/MemoryVK.cpp \
renderer/backend/vulkan/ProgramVK.cpp \
renderer/backend/vulkan/ShaderCompilerVK.cpp \
renderer/backend/vulkan/TextureVK.cpp \
renderer/backend/vulkan/UtilsVK.cpp
LOCAL_EXPORT_LDLIBS += -lvulkan
LOCAL_STATIC_LIBRARIES += cc_glslang
endif

include $(BUILD_STATIC_LIBRARY)

#==============================================================

include $(CLEAR_VARS)

#turn off thumb for extra speed
LOCAL_ARM_MODE := 

LOCAL_MODULE := cc_static
LOCAL_MODULE_FILENAME := libcc

LOCAL_STATIC_LIBRARIES += cc3d
LOCAL_STATIC_LIBRARIES += ccets
LOCAL_STATIC_LIBRARIES += ccnet
LOCAL_STATIC_LIBRARIES += ccui
LOCAL_STATIC_LIBRARIES += audio
LOCAL_STATIC_LIBRARIES += ccs
#LOCAL_STATIC_LIBRARIES += spine

include $(BUILD_STATIC_LIBRARY)
#==============================================================
$(call import-module,android/cpufeatures)
ifneq ($(CC_DISABLE_VULKAN),1)
$(call import-module,renderer/backend/vulkan/glslang)
endif
$(call import-module,freetype2/prebuilt/android)
$(call import-module,platform/android)
$(call import-module,png/prebuilt/android)
$(call import-module,zlib/prebuilt/android)
$(call import-module,jpeg/prebuilt/android)
$(call import-module,webp/prebuilt/android)
$(call import-module,chipmunk/prebuilt/android)
$(call import-module,3d)
$(call import-module,network)
$(call import-module,ui)
$(call import-module,audio/android)
$(call import-module,extensions)
$(call import-module,Box2D/prebuilt/android)
$(call import-module,bullet/prebuilt/android)
$(call import-module,recast)
# $(call import-module,curl/prebuilt/android)
$(call import-module,websockets/prebuilt/android)
$(call import-module,openssl/prebuilt/android)
$(call import-module,flatbuffers)
$(call import-module,uv/prebuilt/android)
$(call import-module,editor-support/cocostudio)
