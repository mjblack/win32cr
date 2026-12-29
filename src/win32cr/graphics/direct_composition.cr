require "./dxgi/common.cr"
require "./../foundation.cr"
require "./../system/com.cr"
require "./direct2_d/common.cr"
require "./direct3_d.cr"
require "./dxgi.cr"
require "./../security.cr"
require "./../libc_bridge.cr"

module Win32cr::Graphics::DirectComposition
  extend self
  COMPOSITIONOBJECT_READ = 1_i32
  COMPOSITIONOBJECT_WRITE = 2_i32
  DCOMPOSITION_MAX_WAITFORCOMPOSITORCLOCK_OBJECTS = 32_u32
  COMPOSITION_STATS_MAX_TARGETS = 256_u32

  enum DCOMPOSITION_BITMAP_INTERPOLATION_MODE
    DCOMPOSITION_BITMAP_INTERPOLATION_MODE_NEAREST_NEIGHBOR = 0_i32
    DCOMPOSITION_BITMAP_INTERPOLATION_MODE_LINEAR = 1_i32
    DCOMPOSITION_BITMAP_INTERPOLATION_MODE_INHERIT = -1_i32
  end
  enum DCOMPOSITION_BORDER_MODE
    DCOMPOSITION_BORDER_MODE_SOFT = 0_i32
    DCOMPOSITION_BORDER_MODE_HARD = 1_i32
    DCOMPOSITION_BORDER_MODE_INHERIT = -1_i32
  end
  enum DCOMPOSITION_COMPOSITE_MODE
    DCOMPOSITION_COMPOSITE_MODE_SOURCE_OVER = 0_i32
    DCOMPOSITION_COMPOSITE_MODE_DESTINATION_INVERT = 1_i32
    DCOMPOSITION_COMPOSITE_MODE_MIN_BLEND = 2_i32
    DCOMPOSITION_COMPOSITE_MODE_INHERIT = -1_i32
  end
  enum DCOMPOSITION_BACKFACE_VISIBILITY
    DCOMPOSITION_BACKFACE_VISIBILITY_VISIBLE = 0_i32
    DCOMPOSITION_BACKFACE_VISIBILITY_HIDDEN = 1_i32
    DCOMPOSITION_BACKFACE_VISIBILITY_INHERIT = -1_i32
  end
  enum DCOMPOSITION_OPACITY_MODE
    DCOMPOSITION_OPACITY_MODE_LAYER = 0_i32
    DCOMPOSITION_OPACITY_MODE_MULTIPLY = 1_i32
    DCOMPOSITION_OPACITY_MODE_INHERIT = -1_i32
  end
  enum DCOMPOSITION_DEPTH_MODE
    DCOMPOSITION_DEPTH_MODE_TREE = 0_i32
    DCOMPOSITION_DEPTH_MODE_SPATIAL = 1_i32
    DCOMPOSITION_DEPTH_MODE_SORTED = 3_i32
    DCOMPOSITION_DEPTH_MODE_INHERIT = -1_i32
  end
  enum COMPOSITION_FRAME_ID_TYPE
    COMPOSITION_FRAME_ID_CREATED = 0_i32
    COMPOSITION_FRAME_ID_CONFIRMED = 1_i32
    COMPOSITION_FRAME_ID_COMPLETED = 2_i32
  end

  @[Extern]
  struct DCOMPOSITION_FRAME_STATISTICS
    property lastFrameTime : Int64
    property currentCompositionRate : Win32cr::Graphics::Dxgi::Common::DXGI_RATIONAL
    property currentTime : Int64
    property timeFrequency : Int64
    property nextEstimatedFrameTime : Int64
    def initialize(@lastFrameTime : Int64, @currentCompositionRate : Win32cr::Graphics::Dxgi::Common::DXGI_RATIONAL, @currentTime : Int64, @timeFrequency : Int64, @nextEstimatedFrameTime : Int64)
    end
  end

  @[Extern]
  struct COMPOSITION_FRAME_STATS
    property startTime : UInt64
    property targetTime : UInt64
    property framePeriod : UInt64
    def initialize(@startTime : UInt64, @targetTime : UInt64, @framePeriod : UInt64)
    end
  end

  @[Extern]
  struct COMPOSITION_TARGET_ID
    property displayAdapterLuid : Win32cr::Foundation::LUID
    property renderAdapterLuid : Win32cr::Foundation::LUID
    property vidPnSourceId : UInt32
    property vidPnTargetId : UInt32
    property uniqueId : UInt32
    def initialize(@displayAdapterLuid : Win32cr::Foundation::LUID, @renderAdapterLuid : Win32cr::Foundation::LUID, @vidPnSourceId : UInt32, @vidPnTargetId : UInt32, @uniqueId : UInt32)
    end
  end

  @[Extern]
  struct COMPOSITION_STATS
    property presentCount : UInt32
    property refreshCount : UInt32
    property virtualRefreshCount : UInt32
    property time : UInt64
    def initialize(@presentCount : UInt32, @refreshCount : UInt32, @virtualRefreshCount : UInt32, @time : UInt64)
    end
  end

  @[Extern]
  struct COMPOSITION_TARGET_STATS
    property outstandingPresents : UInt32
    property presentTime : UInt64
    property vblankDuration : UInt64
    property presentedStats : Win32cr::Graphics::DirectComposition::COMPOSITION_STATS
    property completedStats : Win32cr::Graphics::DirectComposition::COMPOSITION_STATS
    def initialize(@outstandingPresents : UInt32, @presentTime : UInt64, @vblankDuration : UInt64, @presentedStats : Win32cr::Graphics::DirectComposition::COMPOSITION_STATS, @completedStats : Win32cr::Graphics::DirectComposition::COMPOSITION_STATS)
    end
  end

  @[Extern]
  struct DCompositionInkTrailPoint
    property x : Float32
    property y : Float32
    property radius : Float32
    def initialize(@x : Float32, @y : Float32, @radius : Float32)
    end
  end

  @[Extern]
  struct IDCompositionAnimationVtable
    getter query_interface : Proc(IDCompositionAnimation*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionAnimation*, UInt32)
    getter release : Proc(IDCompositionAnimation*, UInt32)
    getter reset : Proc(IDCompositionAnimation*, Win32cr::Foundation::HRESULT)
    getter set_absolute_begin_time : Proc(IDCompositionAnimation*, Int64, Win32cr::Foundation::HRESULT)
    getter add_cubic : Proc(IDCompositionAnimation*, Float64, Float32, Float32, Float32, Float32, Win32cr::Foundation::HRESULT)
    getter add_sinusoidal : Proc(IDCompositionAnimation*, Float64, Float32, Float32, Float32, Float32, Win32cr::Foundation::HRESULT)
    getter add_repeat : Proc(IDCompositionAnimation*, Float64, Float64, Win32cr::Foundation::HRESULT)
    getter end__ : Proc(IDCompositionAnimation*, Float64, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @reset, @set_absolute_begin_time, @add_cubic, @add_sinusoidal, @add_repeat, @end__)
    end
  end

  @[Extern]
  struct IDCompositionAnimation
    GUID = LibC::GUID.new(0xcbfd91d9_u32, 0x51b2_u16, 0x45e4_u16, StaticArray[0xb3_u8, 0xde_u8, 0xd1_u8, 0x9c_u8, 0xcf_u8, 0xb8_u8, 0x63_u8, 0xc5_u8])
    getter lpVtbl : IDCompositionAnimationVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionAnimation*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionAnimation*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionAnimation*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def reset(this : IDCompositionAnimation*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.reset.call(this)
    end
    def set_absolute_begin_time(this : IDCompositionAnimation*, beginTime : Int64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_absolute_begin_time.call(this, beginTime)
    end
    def add_cubic(this : IDCompositionAnimation*, beginOffset : Float64, constantCoefficient : Float32, linearCoefficient : Float32, quadraticCoefficient : Float32, cubicCoefficient : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_cubic.call(this, beginOffset, constantCoefficient, linearCoefficient, quadraticCoefficient, cubicCoefficient)
    end
    def add_sinusoidal(this : IDCompositionAnimation*, beginOffset : Float64, bias : Float32, amplitude : Float32, frequency : Float32, phase : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_sinusoidal.call(this, beginOffset, bias, amplitude, frequency, phase)
    end
    def add_repeat(this : IDCompositionAnimation*, beginOffset : Float64, durationToRepeat : Float64) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_repeat.call(this, beginOffset, durationToRepeat)
    end
    def end__(this : IDCompositionAnimation*, endOffset : Float64, endValue : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.end__.call(this, endOffset, endValue)
    end

  end

  @[Extern]
  struct IDCompositionDeviceVtable
    getter query_interface : Proc(IDCompositionDevice*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionDevice*, UInt32)
    getter release : Proc(IDCompositionDevice*, UInt32)
    getter commit : Proc(IDCompositionDevice*, Win32cr::Foundation::HRESULT)
    getter wait_for_commit_completion : Proc(IDCompositionDevice*, Win32cr::Foundation::HRESULT)
    getter get_frame_statistics : Proc(IDCompositionDevice*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*, Win32cr::Foundation::HRESULT)
    getter create_target_for_hwnd : Proc(IDCompositionDevice*, Win32cr::Foundation::HWND, Win32cr::Foundation::BOOL, Void**, Win32cr::Foundation::HRESULT)
    getter create_visual : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface : Proc(IDCompositionDevice*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_virtual_surface : Proc(IDCompositionDevice*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface_from_handle : Proc(IDCompositionDevice*, Win32cr::Foundation::HANDLE, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface_from_hwnd : Proc(IDCompositionDevice*, Win32cr::Foundation::HWND, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_skew_transform : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform_group : Proc(IDCompositionDevice*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform3_d : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform3_d : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform3_d : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform3_d : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform3_d_group : Proc(IDCompositionDevice*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_effect_group : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rectangle_clip : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_animation : Proc(IDCompositionDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter check_device_state : Proc(IDCompositionDevice*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @commit, @wait_for_commit_completion, @get_frame_statistics, @create_target_for_hwnd, @create_visual, @create_surface, @create_virtual_surface, @create_surface_from_handle, @create_surface_from_hwnd, @create_translate_transform, @create_scale_transform, @create_rotate_transform, @create_skew_transform, @create_matrix_transform, @create_transform_group, @create_translate_transform3_d, @create_scale_transform3_d, @create_rotate_transform3_d, @create_matrix_transform3_d, @create_transform3_d_group, @create_effect_group, @create_rectangle_clip, @create_animation, @check_device_state)
    end
  end

  @[Extern]
  struct IDCompositionDevice
    GUID = LibC::GUID.new(0xc37ea93a_u32, 0xe7aa_u16, 0x450d_u16, StaticArray[0xb1_u8, 0x6f_u8, 0x97_u8, 0x46_u8, 0xcb_u8, 0x4_u8, 0x7_u8, 0xf3_u8])
    getter lpVtbl : IDCompositionDeviceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionDevice*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionDevice*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionDevice*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def commit(this : IDCompositionDevice*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this)
    end
    def wait_for_commit_completion(this : IDCompositionDevice*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_commit_completion.call(this)
    end
    def get_frame_statistics(this : IDCompositionDevice*, statistics : Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_frame_statistics.call(this, statistics)
    end
    def create_target_for_hwnd(this : IDCompositionDevice*, hwnd : Win32cr::Foundation::HWND, topmost : Win32cr::Foundation::BOOL, target : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_target_for_hwnd.call(this, hwnd, topmost, target)
    end
    def create_visual(this : IDCompositionDevice*, visual : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_visual.call(this, visual)
    end
    def create_surface(this : IDCompositionDevice*, width : UInt32, height : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface.call(this, width, height, pixelFormat, alphaMode, surface)
    end
    def create_virtual_surface(this : IDCompositionDevice*, initialWidth : UInt32, initialHeight : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, virtualSurface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_surface.call(this, initialWidth, initialHeight, pixelFormat, alphaMode, virtualSurface)
    end
    def create_surface_from_handle(this : IDCompositionDevice*, handle : Win32cr::Foundation::HANDLE, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface_from_handle.call(this, handle, surface)
    end
    def create_surface_from_hwnd(this : IDCompositionDevice*, hwnd : Win32cr::Foundation::HWND, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface_from_hwnd.call(this, hwnd, surface)
    end
    def create_translate_transform(this : IDCompositionDevice*, translateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform.call(this, translateTransform)
    end
    def create_scale_transform(this : IDCompositionDevice*, scaleTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform.call(this, scaleTransform)
    end
    def create_rotate_transform(this : IDCompositionDevice*, rotateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform.call(this, rotateTransform)
    end
    def create_skew_transform(this : IDCompositionDevice*, skewTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_skew_transform.call(this, skewTransform)
    end
    def create_matrix_transform(this : IDCompositionDevice*, matrixTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform.call(this, matrixTransform)
    end
    def create_transform_group(this : IDCompositionDevice*, transforms : Void**, elements : UInt32, transformGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform_group.call(this, transforms, elements, transformGroup)
    end
    def create_translate_transform3_d(this : IDCompositionDevice*, translateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform3_d.call(this, translateTransform3D)
    end
    def create_scale_transform3_d(this : IDCompositionDevice*, scaleTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform3_d.call(this, scaleTransform3D)
    end
    def create_rotate_transform3_d(this : IDCompositionDevice*, rotateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform3_d.call(this, rotateTransform3D)
    end
    def create_matrix_transform3_d(this : IDCompositionDevice*, matrixTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform3_d.call(this, matrixTransform3D)
    end
    def create_transform3_d_group(this : IDCompositionDevice*, transforms3D : Void**, elements : UInt32, transform3DGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform3_d_group.call(this, transforms3D, elements, transform3DGroup)
    end
    def create_effect_group(this : IDCompositionDevice*, effectGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_effect_group.call(this, effectGroup)
    end
    def create_rectangle_clip(this : IDCompositionDevice*, clip : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rectangle_clip.call(this, clip)
    end
    def create_animation(this : IDCompositionDevice*, animation : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_animation.call(this, animation)
    end
    def check_device_state(this : IDCompositionDevice*, pfValid : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.check_device_state.call(this, pfValid)
    end

  end

  @[Extern]
  struct IDCompositionTargetVtable
    getter query_interface : Proc(IDCompositionTarget*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionTarget*, UInt32)
    getter release : Proc(IDCompositionTarget*, UInt32)
    getter set_root : Proc(IDCompositionTarget*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_root)
    end
  end

  @[Extern]
  struct IDCompositionTarget
    GUID = LibC::GUID.new(0xeacdd04c_u32, 0x117e_u16, 0x4e17_u16, StaticArray[0x88_u8, 0xf4_u8, 0xd1_u8, 0xb1_u8, 0x2b_u8, 0xe_u8, 0x3d_u8, 0x89_u8])
    getter lpVtbl : IDCompositionTargetVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionTarget*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionTarget*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionTarget*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_root(this : IDCompositionTarget*, visual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_root.call(this, visual)
    end

  end

  @[Extern]
  struct IDCompositionVisualVtable
    getter query_interface : Proc(IDCompositionVisual*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionVisual*, UInt32)
    getter release : Proc(IDCompositionVisual*, UInt32)
    getter set_offset_x_1 : Proc(IDCompositionVisual*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_x_2 : Proc(IDCompositionVisual*, Float32, Win32cr::Foundation::HRESULT)
    getter set_offset_y_1 : Proc(IDCompositionVisual*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_y_2 : Proc(IDCompositionVisual*, Float32, Win32cr::Foundation::HRESULT)
    getter set_transform_1 : Proc(IDCompositionVisual*, Void*, Win32cr::Foundation::HRESULT)
    getter set_transform_2 : Proc(IDCompositionVisual*, Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*, Win32cr::Foundation::HRESULT)
    getter set_transform_parent : Proc(IDCompositionVisual*, Void*, Win32cr::Foundation::HRESULT)
    getter set_effect : Proc(IDCompositionVisual*, Void*, Win32cr::Foundation::HRESULT)
    getter set_bitmap_interpolation_mode : Proc(IDCompositionVisual*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BITMAP_INTERPOLATION_MODE, Win32cr::Foundation::HRESULT)
    getter set_border_mode : Proc(IDCompositionVisual*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BORDER_MODE, Win32cr::Foundation::HRESULT)
    getter set_clip_1 : Proc(IDCompositionVisual*, Void*, Win32cr::Foundation::HRESULT)
    getter set_clip_2 : Proc(IDCompositionVisual*, Win32cr::Graphics::Direct2D::Common::D2D_RECT_F*, Win32cr::Foundation::HRESULT)
    getter set_content : Proc(IDCompositionVisual*, Void*, Win32cr::Foundation::HRESULT)
    getter add_visual : Proc(IDCompositionVisual*, Void*, Win32cr::Foundation::BOOL, Void*, Win32cr::Foundation::HRESULT)
    getter remove_visual : Proc(IDCompositionVisual*, Void*, Win32cr::Foundation::HRESULT)
    getter remove_all_visuals : Proc(IDCompositionVisual*, Win32cr::Foundation::HRESULT)
    getter set_composite_mode : Proc(IDCompositionVisual*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_COMPOSITE_MODE, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_offset_x_1, @set_offset_x_2, @set_offset_y_1, @set_offset_y_2, @set_transform_1, @set_transform_2, @set_transform_parent, @set_effect, @set_bitmap_interpolation_mode, @set_border_mode, @set_clip_1, @set_clip_2, @set_content, @add_visual, @remove_visual, @remove_all_visuals, @set_composite_mode)
    end
  end

  @[Extern]
  struct IDCompositionVisual
    GUID = LibC::GUID.new(0x4d93059d_u32, 0x97b_u16, 0x4651_u16, StaticArray[0x9a_u8, 0x60_u8, 0xf0_u8, 0xf2_u8, 0x51_u8, 0x16_u8, 0xe2_u8, 0xf3_u8])
    getter lpVtbl : IDCompositionVisualVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionVisual*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionVisual*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionVisual*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_offset_x_1(this : IDCompositionVisual*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_1.call(this, animation)
    end
    def set_offset_x_2(this : IDCompositionVisual*, offsetX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_2.call(this, offsetX)
    end
    def set_offset_y_1(this : IDCompositionVisual*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_1.call(this, animation)
    end
    def set_offset_y_2(this : IDCompositionVisual*, offsetY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_2.call(this, offsetY)
    end
    def set_transform_1(this : IDCompositionVisual*, transform : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_1.call(this, transform)
    end
    def set_transform_2(this : IDCompositionVisual*, matrix : Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_2.call(this, matrix)
    end
    def set_transform_parent(this : IDCompositionVisual*, visual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_parent.call(this, visual)
    end
    def set_effect(this : IDCompositionVisual*, effect : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_effect.call(this, effect)
    end
    def set_bitmap_interpolation_mode(this : IDCompositionVisual*, interpolationMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BITMAP_INTERPOLATION_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bitmap_interpolation_mode.call(this, interpolationMode)
    end
    def set_border_mode(this : IDCompositionVisual*, borderMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BORDER_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_border_mode.call(this, borderMode)
    end
    def set_clip_1(this : IDCompositionVisual*, clip : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clip_1.call(this, clip)
    end
    def set_clip_2(this : IDCompositionVisual*, rect : Win32cr::Graphics::Direct2D::Common::D2D_RECT_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clip_2.call(this, rect)
    end
    def set_content(this : IDCompositionVisual*, content : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_content.call(this, content)
    end
    def add_visual(this : IDCompositionVisual*, visual : Void*, insertAbove : Win32cr::Foundation::BOOL, referenceVisual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_visual.call(this, visual, insertAbove, referenceVisual)
    end
    def remove_visual(this : IDCompositionVisual*, visual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_visual.call(this, visual)
    end
    def remove_all_visuals(this : IDCompositionVisual*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_all_visuals.call(this)
    end
    def set_composite_mode(this : IDCompositionVisual*, compositeMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_COMPOSITE_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composite_mode.call(this, compositeMode)
    end

  end

  @[Extern]
  struct IDCompositionEffectVtable
    getter query_interface : Proc(IDCompositionEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionEffect*, UInt32)
    getter release : Proc(IDCompositionEffect*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IDCompositionEffect
    GUID = LibC::GUID.new(0xec81b08f_u32, 0xbfcb_u16, 0x4e8d_u16, StaticArray[0xb1_u8, 0x93_u8, 0xa9_u8, 0x15_u8, 0x58_u8, 0x79_u8, 0x99_u8, 0xe8_u8])
    getter lpVtbl : IDCompositionEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct IDCompositionTransform3DVtable
    getter query_interface : Proc(IDCompositionTransform3D*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionTransform3D*, UInt32)
    getter release : Proc(IDCompositionTransform3D*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IDCompositionTransform3D
    GUID = LibC::GUID.new(0x71185722_u32, 0x246b_u16, 0x41f2_u16, StaticArray[0xaa_u8, 0xd1_u8, 0x4_u8, 0x43_u8, 0xf7_u8, 0xf4_u8, 0xbf_u8, 0xc2_u8])
    getter lpVtbl : IDCompositionTransform3DVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionTransform3D*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionTransform3D*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionTransform3D*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct IDCompositionTransformVtable
    getter query_interface : Proc(IDCompositionTransform*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionTransform*, UInt32)
    getter release : Proc(IDCompositionTransform*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IDCompositionTransform
    GUID = LibC::GUID.new(0xfd55faa7_u32, 0x37e0_u16, 0x4c20_u16, StaticArray[0x95_u8, 0xd2_u8, 0x9b_u8, 0xe4_u8, 0x5b_u8, 0xc3_u8, 0x3f_u8, 0x55_u8])
    getter lpVtbl : IDCompositionTransformVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionTransform*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionTransform*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionTransform*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct IDCompositionTranslateTransformVtable
    getter query_interface : Proc(IDCompositionTranslateTransform*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionTranslateTransform*, UInt32)
    getter release : Proc(IDCompositionTranslateTransform*, UInt32)
    getter set_offset_x_1 : Proc(IDCompositionTranslateTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_x_2 : Proc(IDCompositionTranslateTransform*, Float32, Win32cr::Foundation::HRESULT)
    getter set_offset_y_1 : Proc(IDCompositionTranslateTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_y_2 : Proc(IDCompositionTranslateTransform*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_offset_x_1, @set_offset_x_2, @set_offset_y_1, @set_offset_y_2)
    end
  end

  @[Extern]
  struct IDCompositionTranslateTransform
    GUID = LibC::GUID.new(0x6791122_u32, 0xc6f0_u16, 0x417d_u16, StaticArray[0x83_u8, 0x23_u8, 0x26_u8, 0x9e_u8, 0x98_u8, 0x7f_u8, 0x59_u8, 0x54_u8])
    getter lpVtbl : IDCompositionTranslateTransformVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionTranslateTransform*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionTranslateTransform*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionTranslateTransform*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_offset_x_1(this : IDCompositionTranslateTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_1.call(this, animation)
    end
    def set_offset_x_2(this : IDCompositionTranslateTransform*, offsetX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_2.call(this, offsetX)
    end
    def set_offset_y_1(this : IDCompositionTranslateTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_1.call(this, animation)
    end
    def set_offset_y_2(this : IDCompositionTranslateTransform*, offsetY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_2.call(this, offsetY)
    end

  end

  @[Extern]
  struct IDCompositionScaleTransformVtable
    getter query_interface : Proc(IDCompositionScaleTransform*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionScaleTransform*, UInt32)
    getter release : Proc(IDCompositionScaleTransform*, UInt32)
    getter set_scale_x_1 : Proc(IDCompositionScaleTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_scale_x_2 : Proc(IDCompositionScaleTransform*, Float32, Win32cr::Foundation::HRESULT)
    getter set_scale_y_1 : Proc(IDCompositionScaleTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_scale_y_2 : Proc(IDCompositionScaleTransform*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_x_1 : Proc(IDCompositionScaleTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_x_2 : Proc(IDCompositionScaleTransform*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_y_1 : Proc(IDCompositionScaleTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_y_2 : Proc(IDCompositionScaleTransform*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_scale_x_1, @set_scale_x_2, @set_scale_y_1, @set_scale_y_2, @set_center_x_1, @set_center_x_2, @set_center_y_1, @set_center_y_2)
    end
  end

  @[Extern]
  struct IDCompositionScaleTransform
    GUID = LibC::GUID.new(0x71fde914_u32, 0x40ef_u16, 0x45ef_u16, StaticArray[0xbd_u8, 0x51_u8, 0x68_u8, 0xb0_u8, 0x37_u8, 0xc3_u8, 0x39_u8, 0xf9_u8])
    getter lpVtbl : IDCompositionScaleTransformVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionScaleTransform*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionScaleTransform*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionScaleTransform*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_scale_x_1(this : IDCompositionScaleTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scale_x_1.call(this, animation)
    end
    def set_scale_x_2(this : IDCompositionScaleTransform*, scaleX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scale_x_2.call(this, scaleX)
    end
    def set_scale_y_1(this : IDCompositionScaleTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scale_y_1.call(this, animation)
    end
    def set_scale_y_2(this : IDCompositionScaleTransform*, scaleY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scale_y_2.call(this, scaleY)
    end
    def set_center_x_1(this : IDCompositionScaleTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_x_1.call(this, animation)
    end
    def set_center_x_2(this : IDCompositionScaleTransform*, centerX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_x_2.call(this, centerX)
    end
    def set_center_y_1(this : IDCompositionScaleTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_y_1.call(this, animation)
    end
    def set_center_y_2(this : IDCompositionScaleTransform*, centerY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_y_2.call(this, centerY)
    end

  end

  @[Extern]
  struct IDCompositionRotateTransformVtable
    getter query_interface : Proc(IDCompositionRotateTransform*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionRotateTransform*, UInt32)
    getter release : Proc(IDCompositionRotateTransform*, UInt32)
    getter set_angle_1 : Proc(IDCompositionRotateTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_angle_2 : Proc(IDCompositionRotateTransform*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_x_1 : Proc(IDCompositionRotateTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_x_2 : Proc(IDCompositionRotateTransform*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_y_1 : Proc(IDCompositionRotateTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_y_2 : Proc(IDCompositionRotateTransform*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_angle_1, @set_angle_2, @set_center_x_1, @set_center_x_2, @set_center_y_1, @set_center_y_2)
    end
  end

  @[Extern]
  struct IDCompositionRotateTransform
    GUID = LibC::GUID.new(0x641ed83c_u32, 0xae96_u16, 0x46c5_u16, StaticArray[0x90_u8, 0xdc_u8, 0x32_u8, 0x77_u8, 0x4c_u8, 0xc5_u8, 0xc6_u8, 0xd5_u8])
    getter lpVtbl : IDCompositionRotateTransformVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionRotateTransform*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionRotateTransform*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionRotateTransform*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_angle_1(this : IDCompositionRotateTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_angle_1.call(this, animation)
    end
    def set_angle_2(this : IDCompositionRotateTransform*, angle : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_angle_2.call(this, angle)
    end
    def set_center_x_1(this : IDCompositionRotateTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_x_1.call(this, animation)
    end
    def set_center_x_2(this : IDCompositionRotateTransform*, centerX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_x_2.call(this, centerX)
    end
    def set_center_y_1(this : IDCompositionRotateTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_y_1.call(this, animation)
    end
    def set_center_y_2(this : IDCompositionRotateTransform*, centerY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_y_2.call(this, centerY)
    end

  end

  @[Extern]
  struct IDCompositionSkewTransformVtable
    getter query_interface : Proc(IDCompositionSkewTransform*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionSkewTransform*, UInt32)
    getter release : Proc(IDCompositionSkewTransform*, UInt32)
    getter set_angle_x_1 : Proc(IDCompositionSkewTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_angle_x_2 : Proc(IDCompositionSkewTransform*, Float32, Win32cr::Foundation::HRESULT)
    getter set_angle_y_1 : Proc(IDCompositionSkewTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_angle_y_2 : Proc(IDCompositionSkewTransform*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_x_1 : Proc(IDCompositionSkewTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_x_2 : Proc(IDCompositionSkewTransform*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_y_1 : Proc(IDCompositionSkewTransform*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_y_2 : Proc(IDCompositionSkewTransform*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_angle_x_1, @set_angle_x_2, @set_angle_y_1, @set_angle_y_2, @set_center_x_1, @set_center_x_2, @set_center_y_1, @set_center_y_2)
    end
  end

  @[Extern]
  struct IDCompositionSkewTransform
    GUID = LibC::GUID.new(0xe57aa735_u32, 0xdcdb_u16, 0x4c72_u16, StaticArray[0x9c_u8, 0x61_u8, 0x5_u8, 0x91_u8, 0xf5_u8, 0x88_u8, 0x89_u8, 0xee_u8])
    getter lpVtbl : IDCompositionSkewTransformVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionSkewTransform*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionSkewTransform*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionSkewTransform*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_angle_x_1(this : IDCompositionSkewTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_angle_x_1.call(this, animation)
    end
    def set_angle_x_2(this : IDCompositionSkewTransform*, angleX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_angle_x_2.call(this, angleX)
    end
    def set_angle_y_1(this : IDCompositionSkewTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_angle_y_1.call(this, animation)
    end
    def set_angle_y_2(this : IDCompositionSkewTransform*, angleY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_angle_y_2.call(this, angleY)
    end
    def set_center_x_1(this : IDCompositionSkewTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_x_1.call(this, animation)
    end
    def set_center_x_2(this : IDCompositionSkewTransform*, centerX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_x_2.call(this, centerX)
    end
    def set_center_y_1(this : IDCompositionSkewTransform*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_y_1.call(this, animation)
    end
    def set_center_y_2(this : IDCompositionSkewTransform*, centerY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_y_2.call(this, centerY)
    end

  end

  @[Extern]
  struct IDCompositionMatrixTransformVtable
    getter query_interface : Proc(IDCompositionMatrixTransform*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionMatrixTransform*, UInt32)
    getter release : Proc(IDCompositionMatrixTransform*, UInt32)
    getter set_matrix : Proc(IDCompositionMatrixTransform*, Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*, Win32cr::Foundation::HRESULT)
    getter set_matrix_element_1 : Proc(IDCompositionMatrixTransform*, Int32, Int32, Void*, Win32cr::Foundation::HRESULT)
    getter set_matrix_element_2 : Proc(IDCompositionMatrixTransform*, Int32, Int32, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_matrix, @set_matrix_element_1, @set_matrix_element_2)
    end
  end

  @[Extern]
  struct IDCompositionMatrixTransform
    GUID = LibC::GUID.new(0x16cdff07_u32, 0xc503_u16, 0x419c_u16, StaticArray[0x83_u8, 0xf2_u8, 0x9_u8, 0x65_u8, 0xc7_u8, 0xaf_u8, 0x1f_u8, 0xa6_u8])
    getter lpVtbl : IDCompositionMatrixTransformVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionMatrixTransform*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionMatrixTransform*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionMatrixTransform*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_matrix(this : IDCompositionMatrixTransform*, matrix : Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_matrix.call(this, matrix)
    end
    def set_matrix_element_1(this : IDCompositionMatrixTransform*, row : Int32, column : Int32, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_matrix_element_1.call(this, row, column, animation)
    end
    def set_matrix_element_2(this : IDCompositionMatrixTransform*, row : Int32, column : Int32, value : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_matrix_element_2.call(this, row, column, value)
    end

  end

  @[Extern]
  struct IDCompositionEffectGroupVtable
    getter query_interface : Proc(IDCompositionEffectGroup*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionEffectGroup*, UInt32)
    getter release : Proc(IDCompositionEffectGroup*, UInt32)
    getter set_opacity_1 : Proc(IDCompositionEffectGroup*, Void*, Win32cr::Foundation::HRESULT)
    getter set_opacity_2 : Proc(IDCompositionEffectGroup*, Float32, Win32cr::Foundation::HRESULT)
    getter set_transform3_d : Proc(IDCompositionEffectGroup*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_opacity_1, @set_opacity_2, @set_transform3_d)
    end
  end

  @[Extern]
  struct IDCompositionEffectGroup
    GUID = LibC::GUID.new(0xa7929a74_u32, 0xe6b2_u16, 0x4bd6_u16, StaticArray[0x8b_u8, 0x95_u8, 0x40_u8, 0x40_u8, 0x11_u8, 0x9c_u8, 0xa3_u8, 0x4d_u8])
    getter lpVtbl : IDCompositionEffectGroupVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionEffectGroup*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionEffectGroup*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionEffectGroup*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_opacity_1(this : IDCompositionEffectGroup*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_opacity_1.call(this, animation)
    end
    def set_opacity_2(this : IDCompositionEffectGroup*, opacity : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_opacity_2.call(this, opacity)
    end
    def set_transform3_d(this : IDCompositionEffectGroup*, transform3D : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform3_d.call(this, transform3D)
    end

  end

  @[Extern]
  struct IDCompositionTranslateTransform3DVtable
    getter query_interface : Proc(IDCompositionTranslateTransform3D*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionTranslateTransform3D*, UInt32)
    getter release : Proc(IDCompositionTranslateTransform3D*, UInt32)
    getter set_offset_x_1 : Proc(IDCompositionTranslateTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_x_2 : Proc(IDCompositionTranslateTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_offset_y_1 : Proc(IDCompositionTranslateTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_y_2 : Proc(IDCompositionTranslateTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_offset_z_1 : Proc(IDCompositionTranslateTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_z_2 : Proc(IDCompositionTranslateTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_offset_x_1, @set_offset_x_2, @set_offset_y_1, @set_offset_y_2, @set_offset_z_1, @set_offset_z_2)
    end
  end

  @[Extern]
  struct IDCompositionTranslateTransform3D
    GUID = LibC::GUID.new(0x91636d4b_u32, 0x9ba1_u16, 0x4532_u16, StaticArray[0xaa_u8, 0xf7_u8, 0xe3_u8, 0x34_u8, 0x49_u8, 0x94_u8, 0xd7_u8, 0x88_u8])
    getter lpVtbl : IDCompositionTranslateTransform3DVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionTranslateTransform3D*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionTranslateTransform3D*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionTranslateTransform3D*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_offset_x_1(this : IDCompositionTranslateTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_1.call(this, animation)
    end
    def set_offset_x_2(this : IDCompositionTranslateTransform3D*, offsetX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_2.call(this, offsetX)
    end
    def set_offset_y_1(this : IDCompositionTranslateTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_1.call(this, animation)
    end
    def set_offset_y_2(this : IDCompositionTranslateTransform3D*, offsetY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_2.call(this, offsetY)
    end
    def set_offset_z_1(this : IDCompositionTranslateTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_z_1.call(this, animation)
    end
    def set_offset_z_2(this : IDCompositionTranslateTransform3D*, offsetZ : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_z_2.call(this, offsetZ)
    end

  end

  @[Extern]
  struct IDCompositionScaleTransform3DVtable
    getter query_interface : Proc(IDCompositionScaleTransform3D*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionScaleTransform3D*, UInt32)
    getter release : Proc(IDCompositionScaleTransform3D*, UInt32)
    getter set_scale_x_1 : Proc(IDCompositionScaleTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_scale_x_2 : Proc(IDCompositionScaleTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_scale_y_1 : Proc(IDCompositionScaleTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_scale_y_2 : Proc(IDCompositionScaleTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_scale_z_1 : Proc(IDCompositionScaleTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_scale_z_2 : Proc(IDCompositionScaleTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_x_1 : Proc(IDCompositionScaleTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_x_2 : Proc(IDCompositionScaleTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_y_1 : Proc(IDCompositionScaleTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_y_2 : Proc(IDCompositionScaleTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_z_1 : Proc(IDCompositionScaleTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_z_2 : Proc(IDCompositionScaleTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_scale_x_1, @set_scale_x_2, @set_scale_y_1, @set_scale_y_2, @set_scale_z_1, @set_scale_z_2, @set_center_x_1, @set_center_x_2, @set_center_y_1, @set_center_y_2, @set_center_z_1, @set_center_z_2)
    end
  end

  @[Extern]
  struct IDCompositionScaleTransform3D
    GUID = LibC::GUID.new(0x2a9e9ead_u32, 0x364b_u16, 0x4b15_u16, StaticArray[0xa7_u8, 0xc4_u8, 0xa1_u8, 0x99_u8, 0x7f_u8, 0x78_u8, 0xb3_u8, 0x89_u8])
    getter lpVtbl : IDCompositionScaleTransform3DVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionScaleTransform3D*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionScaleTransform3D*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionScaleTransform3D*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_scale_x_1(this : IDCompositionScaleTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scale_x_1.call(this, animation)
    end
    def set_scale_x_2(this : IDCompositionScaleTransform3D*, scaleX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scale_x_2.call(this, scaleX)
    end
    def set_scale_y_1(this : IDCompositionScaleTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scale_y_1.call(this, animation)
    end
    def set_scale_y_2(this : IDCompositionScaleTransform3D*, scaleY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scale_y_2.call(this, scaleY)
    end
    def set_scale_z_1(this : IDCompositionScaleTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scale_z_1.call(this, animation)
    end
    def set_scale_z_2(this : IDCompositionScaleTransform3D*, scaleZ : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_scale_z_2.call(this, scaleZ)
    end
    def set_center_x_1(this : IDCompositionScaleTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_x_1.call(this, animation)
    end
    def set_center_x_2(this : IDCompositionScaleTransform3D*, centerX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_x_2.call(this, centerX)
    end
    def set_center_y_1(this : IDCompositionScaleTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_y_1.call(this, animation)
    end
    def set_center_y_2(this : IDCompositionScaleTransform3D*, centerY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_y_2.call(this, centerY)
    end
    def set_center_z_1(this : IDCompositionScaleTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_z_1.call(this, animation)
    end
    def set_center_z_2(this : IDCompositionScaleTransform3D*, centerZ : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_z_2.call(this, centerZ)
    end

  end

  @[Extern]
  struct IDCompositionRotateTransform3DVtable
    getter query_interface : Proc(IDCompositionRotateTransform3D*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionRotateTransform3D*, UInt32)
    getter release : Proc(IDCompositionRotateTransform3D*, UInt32)
    getter set_angle_1 : Proc(IDCompositionRotateTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_angle_2 : Proc(IDCompositionRotateTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_axis_x_1 : Proc(IDCompositionRotateTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_axis_x_2 : Proc(IDCompositionRotateTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_axis_y_1 : Proc(IDCompositionRotateTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_axis_y_2 : Proc(IDCompositionRotateTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_axis_z_1 : Proc(IDCompositionRotateTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_axis_z_2 : Proc(IDCompositionRotateTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_x_1 : Proc(IDCompositionRotateTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_x_2 : Proc(IDCompositionRotateTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_y_1 : Proc(IDCompositionRotateTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_y_2 : Proc(IDCompositionRotateTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    getter set_center_z_1 : Proc(IDCompositionRotateTransform3D*, Void*, Win32cr::Foundation::HRESULT)
    getter set_center_z_2 : Proc(IDCompositionRotateTransform3D*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_angle_1, @set_angle_2, @set_axis_x_1, @set_axis_x_2, @set_axis_y_1, @set_axis_y_2, @set_axis_z_1, @set_axis_z_2, @set_center_x_1, @set_center_x_2, @set_center_y_1, @set_center_y_2, @set_center_z_1, @set_center_z_2)
    end
  end

  @[Extern]
  struct IDCompositionRotateTransform3D
    GUID = LibC::GUID.new(0xd8f5b23f_u32, 0xd429_u16, 0x4a91_u16, StaticArray[0xb5_u8, 0x5a_u8, 0xd2_u8, 0xf4_u8, 0x5f_u8, 0xd7_u8, 0x5b_u8, 0x18_u8])
    getter lpVtbl : IDCompositionRotateTransform3DVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionRotateTransform3D*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionRotateTransform3D*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionRotateTransform3D*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_angle_1(this : IDCompositionRotateTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_angle_1.call(this, animation)
    end
    def set_angle_2(this : IDCompositionRotateTransform3D*, angle : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_angle_2.call(this, angle)
    end
    def set_axis_x_1(this : IDCompositionRotateTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_axis_x_1.call(this, animation)
    end
    def set_axis_x_2(this : IDCompositionRotateTransform3D*, axisX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_axis_x_2.call(this, axisX)
    end
    def set_axis_y_1(this : IDCompositionRotateTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_axis_y_1.call(this, animation)
    end
    def set_axis_y_2(this : IDCompositionRotateTransform3D*, axisY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_axis_y_2.call(this, axisY)
    end
    def set_axis_z_1(this : IDCompositionRotateTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_axis_z_1.call(this, animation)
    end
    def set_axis_z_2(this : IDCompositionRotateTransform3D*, axisZ : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_axis_z_2.call(this, axisZ)
    end
    def set_center_x_1(this : IDCompositionRotateTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_x_1.call(this, animation)
    end
    def set_center_x_2(this : IDCompositionRotateTransform3D*, centerX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_x_2.call(this, centerX)
    end
    def set_center_y_1(this : IDCompositionRotateTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_y_1.call(this, animation)
    end
    def set_center_y_2(this : IDCompositionRotateTransform3D*, centerY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_y_2.call(this, centerY)
    end
    def set_center_z_1(this : IDCompositionRotateTransform3D*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_z_1.call(this, animation)
    end
    def set_center_z_2(this : IDCompositionRotateTransform3D*, centerZ : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_center_z_2.call(this, centerZ)
    end

  end

  @[Extern]
  struct IDCompositionMatrixTransform3DVtable
    getter query_interface : Proc(IDCompositionMatrixTransform3D*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionMatrixTransform3D*, UInt32)
    getter release : Proc(IDCompositionMatrixTransform3D*, UInt32)
    getter set_matrix : Proc(IDCompositionMatrixTransform3D*, Win32cr::Graphics::Direct3D::D3DMATRIX*, Win32cr::Foundation::HRESULT)
    getter set_matrix_element_1 : Proc(IDCompositionMatrixTransform3D*, Int32, Int32, Void*, Win32cr::Foundation::HRESULT)
    getter set_matrix_element_2 : Proc(IDCompositionMatrixTransform3D*, Int32, Int32, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_matrix, @set_matrix_element_1, @set_matrix_element_2)
    end
  end

  @[Extern]
  struct IDCompositionMatrixTransform3D
    GUID = LibC::GUID.new(0x4b3363f0_u32, 0x643b_u16, 0x41b7_u16, StaticArray[0xb6_u8, 0xe0_u8, 0xcc_u8, 0xf2_u8, 0x2d_u8, 0x34_u8, 0x46_u8, 0x7c_u8])
    getter lpVtbl : IDCompositionMatrixTransform3DVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionMatrixTransform3D*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionMatrixTransform3D*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionMatrixTransform3D*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_matrix(this : IDCompositionMatrixTransform3D*, matrix : Win32cr::Graphics::Direct3D::D3DMATRIX*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_matrix.call(this, matrix)
    end
    def set_matrix_element_1(this : IDCompositionMatrixTransform3D*, row : Int32, column : Int32, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_matrix_element_1.call(this, row, column, animation)
    end
    def set_matrix_element_2(this : IDCompositionMatrixTransform3D*, row : Int32, column : Int32, value : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_matrix_element_2.call(this, row, column, value)
    end

  end

  @[Extern]
  struct IDCompositionClipVtable
    getter query_interface : Proc(IDCompositionClip*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionClip*, UInt32)
    getter release : Proc(IDCompositionClip*, UInt32)
    def initialize(@query_interface, @add_ref, @release)
    end
  end

  @[Extern]
  struct IDCompositionClip
    GUID = LibC::GUID.new(0x64ac3703_u32, 0x9d3f_u16, 0x45ec_u16, StaticArray[0xa1_u8, 0x9_u8, 0x7c_u8, 0xac_u8, 0xe_u8, 0x7a_u8, 0x13_u8, 0xa7_u8])
    getter lpVtbl : IDCompositionClipVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionClip*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionClip*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionClip*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end

  end

  @[Extern]
  struct IDCompositionRectangleClipVtable
    getter query_interface : Proc(IDCompositionRectangleClip*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionRectangleClip*, UInt32)
    getter release : Proc(IDCompositionRectangleClip*, UInt32)
    getter set_left_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_left_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_top_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_top_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_right_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_right_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_bottom_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_bottom_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_top_left_radius_x_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_top_left_radius_x_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_top_left_radius_y_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_top_left_radius_y_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_top_right_radius_x_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_top_right_radius_x_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_top_right_radius_y_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_top_right_radius_y_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_bottom_left_radius_x_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_bottom_left_radius_x_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_bottom_left_radius_y_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_bottom_left_radius_y_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_bottom_right_radius_x_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_bottom_right_radius_x_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    getter set_bottom_right_radius_y_1 : Proc(IDCompositionRectangleClip*, Void*, Win32cr::Foundation::HRESULT)
    getter set_bottom_right_radius_y_2 : Proc(IDCompositionRectangleClip*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_left_1, @set_left_2, @set_top_1, @set_top_2, @set_right_1, @set_right_2, @set_bottom_1, @set_bottom_2, @set_top_left_radius_x_1, @set_top_left_radius_x_2, @set_top_left_radius_y_1, @set_top_left_radius_y_2, @set_top_right_radius_x_1, @set_top_right_radius_x_2, @set_top_right_radius_y_1, @set_top_right_radius_y_2, @set_bottom_left_radius_x_1, @set_bottom_left_radius_x_2, @set_bottom_left_radius_y_1, @set_bottom_left_radius_y_2, @set_bottom_right_radius_x_1, @set_bottom_right_radius_x_2, @set_bottom_right_radius_y_1, @set_bottom_right_radius_y_2)
    end
  end

  @[Extern]
  struct IDCompositionRectangleClip
    GUID = LibC::GUID.new(0x9842ad7d_u32, 0xd9cf_u16, 0x4908_u16, StaticArray[0xae_u8, 0xd7_u8, 0x48_u8, 0xb5_u8, 0x1d_u8, 0xa5_u8, 0xe7_u8, 0xc2_u8])
    getter lpVtbl : IDCompositionRectangleClipVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionRectangleClip*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionRectangleClip*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionRectangleClip*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_left_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_left_1.call(this, animation)
    end
    def set_left_2(this : IDCompositionRectangleClip*, left : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_left_2.call(this, left)
    end
    def set_top_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_top_1.call(this, animation)
    end
    def set_top_2(this : IDCompositionRectangleClip*, top : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_top_2.call(this, top)
    end
    def set_right_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_right_1.call(this, animation)
    end
    def set_right_2(this : IDCompositionRectangleClip*, right : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_right_2.call(this, right)
    end
    def set_bottom_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bottom_1.call(this, animation)
    end
    def set_bottom_2(this : IDCompositionRectangleClip*, bottom : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bottom_2.call(this, bottom)
    end
    def set_top_left_radius_x_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_top_left_radius_x_1.call(this, animation)
    end
    def set_top_left_radius_x_2(this : IDCompositionRectangleClip*, radius : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_top_left_radius_x_2.call(this, radius)
    end
    def set_top_left_radius_y_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_top_left_radius_y_1.call(this, animation)
    end
    def set_top_left_radius_y_2(this : IDCompositionRectangleClip*, radius : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_top_left_radius_y_2.call(this, radius)
    end
    def set_top_right_radius_x_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_top_right_radius_x_1.call(this, animation)
    end
    def set_top_right_radius_x_2(this : IDCompositionRectangleClip*, radius : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_top_right_radius_x_2.call(this, radius)
    end
    def set_top_right_radius_y_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_top_right_radius_y_1.call(this, animation)
    end
    def set_top_right_radius_y_2(this : IDCompositionRectangleClip*, radius : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_top_right_radius_y_2.call(this, radius)
    end
    def set_bottom_left_radius_x_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bottom_left_radius_x_1.call(this, animation)
    end
    def set_bottom_left_radius_x_2(this : IDCompositionRectangleClip*, radius : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bottom_left_radius_x_2.call(this, radius)
    end
    def set_bottom_left_radius_y_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bottom_left_radius_y_1.call(this, animation)
    end
    def set_bottom_left_radius_y_2(this : IDCompositionRectangleClip*, radius : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bottom_left_radius_y_2.call(this, radius)
    end
    def set_bottom_right_radius_x_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bottom_right_radius_x_1.call(this, animation)
    end
    def set_bottom_right_radius_x_2(this : IDCompositionRectangleClip*, radius : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bottom_right_radius_x_2.call(this, radius)
    end
    def set_bottom_right_radius_y_1(this : IDCompositionRectangleClip*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bottom_right_radius_y_1.call(this, animation)
    end
    def set_bottom_right_radius_y_2(this : IDCompositionRectangleClip*, radius : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bottom_right_radius_y_2.call(this, radius)
    end

  end

  @[Extern]
  struct IDCompositionSurfaceVtable
    getter query_interface : Proc(IDCompositionSurface*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionSurface*, UInt32)
    getter release : Proc(IDCompositionSurface*, UInt32)
    getter begin_draw : Proc(IDCompositionSurface*, Win32cr::Foundation::RECT*, LibC::GUID*, Void**, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter end_draw : Proc(IDCompositionSurface*, Win32cr::Foundation::HRESULT)
    getter suspend_draw : Proc(IDCompositionSurface*, Win32cr::Foundation::HRESULT)
    getter resume_draw : Proc(IDCompositionSurface*, Win32cr::Foundation::HRESULT)
    getter scroll : Proc(IDCompositionSurface*, Win32cr::Foundation::RECT*, Win32cr::Foundation::RECT*, Int32, Int32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @begin_draw, @end_draw, @suspend_draw, @resume_draw, @scroll)
    end
  end

  @[Extern]
  struct IDCompositionSurface
    GUID = LibC::GUID.new(0xbb8a4953_u32, 0x2c99_u16, 0x4f5a_u16, StaticArray[0x96_u8, 0xf5_u8, 0x48_u8, 0x19_u8, 0x2_u8, 0x7f_u8, 0xa3_u8, 0xac_u8])
    getter lpVtbl : IDCompositionSurfaceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionSurface*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionSurface*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionSurface*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_draw(this : IDCompositionSurface*, updateRect : Win32cr::Foundation::RECT*, iid : LibC::GUID*, updateObject : Void**, updateOffset : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_draw.call(this, updateRect, iid, updateObject, updateOffset)
    end
    def end_draw(this : IDCompositionSurface*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.end_draw.call(this)
    end
    def suspend_draw(this : IDCompositionSurface*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.suspend_draw.call(this)
    end
    def resume_draw(this : IDCompositionSurface*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume_draw.call(this)
    end
    def scroll(this : IDCompositionSurface*, scrollRect : Win32cr::Foundation::RECT*, clipRect : Win32cr::Foundation::RECT*, offsetX : Int32, offsetY : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.scroll.call(this, scrollRect, clipRect, offsetX, offsetY)
    end

  end

  @[Extern]
  struct IDCompositionVirtualSurfaceVtable
    getter query_interface : Proc(IDCompositionVirtualSurface*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionVirtualSurface*, UInt32)
    getter release : Proc(IDCompositionVirtualSurface*, UInt32)
    getter begin_draw : Proc(IDCompositionVirtualSurface*, Win32cr::Foundation::RECT*, LibC::GUID*, Void**, Win32cr::Foundation::POINT*, Win32cr::Foundation::HRESULT)
    getter end_draw : Proc(IDCompositionVirtualSurface*, Win32cr::Foundation::HRESULT)
    getter suspend_draw : Proc(IDCompositionVirtualSurface*, Win32cr::Foundation::HRESULT)
    getter resume_draw : Proc(IDCompositionVirtualSurface*, Win32cr::Foundation::HRESULT)
    getter scroll : Proc(IDCompositionVirtualSurface*, Win32cr::Foundation::RECT*, Win32cr::Foundation::RECT*, Int32, Int32, Win32cr::Foundation::HRESULT)
    getter resize : Proc(IDCompositionVirtualSurface*, UInt32, UInt32, Win32cr::Foundation::HRESULT)
    getter trim : Proc(IDCompositionVirtualSurface*, Win32cr::Foundation::RECT*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @begin_draw, @end_draw, @suspend_draw, @resume_draw, @scroll, @resize, @trim)
    end
  end

  @[Extern]
  struct IDCompositionVirtualSurface
    GUID = LibC::GUID.new(0xae471c51_u32, 0x5f53_u16, 0x4a24_u16, StaticArray[0x8d_u8, 0x3e_u8, 0xd0_u8, 0xc3_u8, 0x9c_u8, 0x30_u8, 0xb3_u8, 0xf0_u8])
    getter lpVtbl : IDCompositionVirtualSurfaceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionVirtualSurface*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionVirtualSurface*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionVirtualSurface*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def begin_draw(this : IDCompositionVirtualSurface*, updateRect : Win32cr::Foundation::RECT*, iid : LibC::GUID*, updateObject : Void**, updateOffset : Win32cr::Foundation::POINT*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.begin_draw.call(this, updateRect, iid, updateObject, updateOffset)
    end
    def end_draw(this : IDCompositionVirtualSurface*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.end_draw.call(this)
    end
    def suspend_draw(this : IDCompositionVirtualSurface*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.suspend_draw.call(this)
    end
    def resume_draw(this : IDCompositionVirtualSurface*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resume_draw.call(this)
    end
    def scroll(this : IDCompositionVirtualSurface*, scrollRect : Win32cr::Foundation::RECT*, clipRect : Win32cr::Foundation::RECT*, offsetX : Int32, offsetY : Int32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.scroll.call(this, scrollRect, clipRect, offsetX, offsetY)
    end
    def resize(this : IDCompositionVirtualSurface*, width : UInt32, height : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.resize.call(this, width, height)
    end
    def trim(this : IDCompositionVirtualSurface*, rectangles : Win32cr::Foundation::RECT*, count : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.trim.call(this, rectangles, count)
    end

  end

  @[Extern]
  struct IDCompositionDevice2Vtable
    getter query_interface : Proc(IDCompositionDevice2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionDevice2*, UInt32)
    getter release : Proc(IDCompositionDevice2*, UInt32)
    getter commit : Proc(IDCompositionDevice2*, Win32cr::Foundation::HRESULT)
    getter wait_for_commit_completion : Proc(IDCompositionDevice2*, Win32cr::Foundation::HRESULT)
    getter get_frame_statistics : Proc(IDCompositionDevice2*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*, Win32cr::Foundation::HRESULT)
    getter create_visual : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface_factory : Proc(IDCompositionDevice2*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface : Proc(IDCompositionDevice2*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_virtual_surface : Proc(IDCompositionDevice2*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_skew_transform : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform_group : Proc(IDCompositionDevice2*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform3_d : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform3_d : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform3_d : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform3_d : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform3_d_group : Proc(IDCompositionDevice2*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_effect_group : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rectangle_clip : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    getter create_animation : Proc(IDCompositionDevice2*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @commit, @wait_for_commit_completion, @get_frame_statistics, @create_visual, @create_surface_factory, @create_surface, @create_virtual_surface, @create_translate_transform, @create_scale_transform, @create_rotate_transform, @create_skew_transform, @create_matrix_transform, @create_transform_group, @create_translate_transform3_d, @create_scale_transform3_d, @create_rotate_transform3_d, @create_matrix_transform3_d, @create_transform3_d_group, @create_effect_group, @create_rectangle_clip, @create_animation)
    end
  end

  @[Extern]
  struct IDCompositionDevice2
    GUID = LibC::GUID.new(0x75f6468d_u32, 0x1b8e_u16, 0x447c_u16, StaticArray[0x9b_u8, 0xc6_u8, 0x75_u8, 0xfe_u8, 0xa8_u8, 0xb_u8, 0x5b_u8, 0x25_u8])
    getter lpVtbl : IDCompositionDevice2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionDevice2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionDevice2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionDevice2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def commit(this : IDCompositionDevice2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this)
    end
    def wait_for_commit_completion(this : IDCompositionDevice2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_commit_completion.call(this)
    end
    def get_frame_statistics(this : IDCompositionDevice2*, statistics : Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_frame_statistics.call(this, statistics)
    end
    def create_visual(this : IDCompositionDevice2*, visual : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_visual.call(this, visual)
    end
    def create_surface_factory(this : IDCompositionDevice2*, renderingDevice : Void*, surfaceFactory : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface_factory.call(this, renderingDevice, surfaceFactory)
    end
    def create_surface(this : IDCompositionDevice2*, width : UInt32, height : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface.call(this, width, height, pixelFormat, alphaMode, surface)
    end
    def create_virtual_surface(this : IDCompositionDevice2*, initialWidth : UInt32, initialHeight : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, virtualSurface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_surface.call(this, initialWidth, initialHeight, pixelFormat, alphaMode, virtualSurface)
    end
    def create_translate_transform(this : IDCompositionDevice2*, translateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform.call(this, translateTransform)
    end
    def create_scale_transform(this : IDCompositionDevice2*, scaleTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform.call(this, scaleTransform)
    end
    def create_rotate_transform(this : IDCompositionDevice2*, rotateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform.call(this, rotateTransform)
    end
    def create_skew_transform(this : IDCompositionDevice2*, skewTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_skew_transform.call(this, skewTransform)
    end
    def create_matrix_transform(this : IDCompositionDevice2*, matrixTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform.call(this, matrixTransform)
    end
    def create_transform_group(this : IDCompositionDevice2*, transforms : Void**, elements : UInt32, transformGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform_group.call(this, transforms, elements, transformGroup)
    end
    def create_translate_transform3_d(this : IDCompositionDevice2*, translateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform3_d.call(this, translateTransform3D)
    end
    def create_scale_transform3_d(this : IDCompositionDevice2*, scaleTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform3_d.call(this, scaleTransform3D)
    end
    def create_rotate_transform3_d(this : IDCompositionDevice2*, rotateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform3_d.call(this, rotateTransform3D)
    end
    def create_matrix_transform3_d(this : IDCompositionDevice2*, matrixTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform3_d.call(this, matrixTransform3D)
    end
    def create_transform3_d_group(this : IDCompositionDevice2*, transforms3D : Void**, elements : UInt32, transform3DGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform3_d_group.call(this, transforms3D, elements, transform3DGroup)
    end
    def create_effect_group(this : IDCompositionDevice2*, effectGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_effect_group.call(this, effectGroup)
    end
    def create_rectangle_clip(this : IDCompositionDevice2*, clip : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rectangle_clip.call(this, clip)
    end
    def create_animation(this : IDCompositionDevice2*, animation : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_animation.call(this, animation)
    end

  end

  @[Extern]
  struct IDCompositionDesktopDeviceVtable
    getter query_interface : Proc(IDCompositionDesktopDevice*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionDesktopDevice*, UInt32)
    getter release : Proc(IDCompositionDesktopDevice*, UInt32)
    getter commit : Proc(IDCompositionDesktopDevice*, Win32cr::Foundation::HRESULT)
    getter wait_for_commit_completion : Proc(IDCompositionDesktopDevice*, Win32cr::Foundation::HRESULT)
    getter get_frame_statistics : Proc(IDCompositionDesktopDevice*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*, Win32cr::Foundation::HRESULT)
    getter create_visual : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface_factory : Proc(IDCompositionDesktopDevice*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface : Proc(IDCompositionDesktopDevice*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_virtual_surface : Proc(IDCompositionDesktopDevice*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_skew_transform : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform_group : Proc(IDCompositionDesktopDevice*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform3_d : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform3_d : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform3_d : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform3_d : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform3_d_group : Proc(IDCompositionDesktopDevice*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_effect_group : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rectangle_clip : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_animation : Proc(IDCompositionDesktopDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_target_for_hwnd : Proc(IDCompositionDesktopDevice*, Win32cr::Foundation::HWND, Win32cr::Foundation::BOOL, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface_from_handle : Proc(IDCompositionDesktopDevice*, Win32cr::Foundation::HANDLE, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface_from_hwnd : Proc(IDCompositionDesktopDevice*, Win32cr::Foundation::HWND, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @commit, @wait_for_commit_completion, @get_frame_statistics, @create_visual, @create_surface_factory, @create_surface, @create_virtual_surface, @create_translate_transform, @create_scale_transform, @create_rotate_transform, @create_skew_transform, @create_matrix_transform, @create_transform_group, @create_translate_transform3_d, @create_scale_transform3_d, @create_rotate_transform3_d, @create_matrix_transform3_d, @create_transform3_d_group, @create_effect_group, @create_rectangle_clip, @create_animation, @create_target_for_hwnd, @create_surface_from_handle, @create_surface_from_hwnd)
    end
  end

  @[Extern]
  struct IDCompositionDesktopDevice
    GUID = LibC::GUID.new(0x5f4633fe_u32, 0x1e08_u16, 0x4cb8_u16, StaticArray[0x8c_u8, 0x75_u8, 0xce_u8, 0x24_u8, 0x33_u8, 0x3f_u8, 0x56_u8, 0x2_u8])
    getter lpVtbl : IDCompositionDesktopDeviceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionDesktopDevice*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionDesktopDevice*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionDesktopDevice*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def commit(this : IDCompositionDesktopDevice*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this)
    end
    def wait_for_commit_completion(this : IDCompositionDesktopDevice*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_commit_completion.call(this)
    end
    def get_frame_statistics(this : IDCompositionDesktopDevice*, statistics : Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_frame_statistics.call(this, statistics)
    end
    def create_visual(this : IDCompositionDesktopDevice*, visual : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_visual.call(this, visual)
    end
    def create_surface_factory(this : IDCompositionDesktopDevice*, renderingDevice : Void*, surfaceFactory : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface_factory.call(this, renderingDevice, surfaceFactory)
    end
    def create_surface(this : IDCompositionDesktopDevice*, width : UInt32, height : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface.call(this, width, height, pixelFormat, alphaMode, surface)
    end
    def create_virtual_surface(this : IDCompositionDesktopDevice*, initialWidth : UInt32, initialHeight : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, virtualSurface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_surface.call(this, initialWidth, initialHeight, pixelFormat, alphaMode, virtualSurface)
    end
    def create_translate_transform(this : IDCompositionDesktopDevice*, translateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform.call(this, translateTransform)
    end
    def create_scale_transform(this : IDCompositionDesktopDevice*, scaleTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform.call(this, scaleTransform)
    end
    def create_rotate_transform(this : IDCompositionDesktopDevice*, rotateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform.call(this, rotateTransform)
    end
    def create_skew_transform(this : IDCompositionDesktopDevice*, skewTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_skew_transform.call(this, skewTransform)
    end
    def create_matrix_transform(this : IDCompositionDesktopDevice*, matrixTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform.call(this, matrixTransform)
    end
    def create_transform_group(this : IDCompositionDesktopDevice*, transforms : Void**, elements : UInt32, transformGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform_group.call(this, transforms, elements, transformGroup)
    end
    def create_translate_transform3_d(this : IDCompositionDesktopDevice*, translateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform3_d.call(this, translateTransform3D)
    end
    def create_scale_transform3_d(this : IDCompositionDesktopDevice*, scaleTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform3_d.call(this, scaleTransform3D)
    end
    def create_rotate_transform3_d(this : IDCompositionDesktopDevice*, rotateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform3_d.call(this, rotateTransform3D)
    end
    def create_matrix_transform3_d(this : IDCompositionDesktopDevice*, matrixTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform3_d.call(this, matrixTransform3D)
    end
    def create_transform3_d_group(this : IDCompositionDesktopDevice*, transforms3D : Void**, elements : UInt32, transform3DGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform3_d_group.call(this, transforms3D, elements, transform3DGroup)
    end
    def create_effect_group(this : IDCompositionDesktopDevice*, effectGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_effect_group.call(this, effectGroup)
    end
    def create_rectangle_clip(this : IDCompositionDesktopDevice*, clip : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rectangle_clip.call(this, clip)
    end
    def create_animation(this : IDCompositionDesktopDevice*, animation : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_animation.call(this, animation)
    end
    def create_target_for_hwnd(this : IDCompositionDesktopDevice*, hwnd : Win32cr::Foundation::HWND, topmost : Win32cr::Foundation::BOOL, target : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_target_for_hwnd.call(this, hwnd, topmost, target)
    end
    def create_surface_from_handle(this : IDCompositionDesktopDevice*, handle : Win32cr::Foundation::HANDLE, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface_from_handle.call(this, handle, surface)
    end
    def create_surface_from_hwnd(this : IDCompositionDesktopDevice*, hwnd : Win32cr::Foundation::HWND, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface_from_hwnd.call(this, hwnd, surface)
    end

  end

  @[Extern]
  struct IDCompositionDeviceDebugVtable
    getter query_interface : Proc(IDCompositionDeviceDebug*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionDeviceDebug*, UInt32)
    getter release : Proc(IDCompositionDeviceDebug*, UInt32)
    getter enable_debug_counters : Proc(IDCompositionDeviceDebug*, Win32cr::Foundation::HRESULT)
    getter disable_debug_counters : Proc(IDCompositionDeviceDebug*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @enable_debug_counters, @disable_debug_counters)
    end
  end

  @[Extern]
  struct IDCompositionDeviceDebug
    GUID = LibC::GUID.new(0xa1a3c64a_u32, 0x224f_u16, 0x4a81_u16, StaticArray[0x97_u8, 0x73_u8, 0x4f_u8, 0x3_u8, 0xa8_u8, 0x9d_u8, 0x3c_u8, 0x6c_u8])
    getter lpVtbl : IDCompositionDeviceDebugVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionDeviceDebug*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionDeviceDebug*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionDeviceDebug*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def enable_debug_counters(this : IDCompositionDeviceDebug*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enable_debug_counters.call(this)
    end
    def disable_debug_counters(this : IDCompositionDeviceDebug*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disable_debug_counters.call(this)
    end

  end

  @[Extern]
  struct IDCompositionSurfaceFactoryVtable
    getter query_interface : Proc(IDCompositionSurfaceFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionSurfaceFactory*, UInt32)
    getter release : Proc(IDCompositionSurfaceFactory*, UInt32)
    getter create_surface : Proc(IDCompositionSurfaceFactory*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_virtual_surface : Proc(IDCompositionSurfaceFactory*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_surface, @create_virtual_surface)
    end
  end

  @[Extern]
  struct IDCompositionSurfaceFactory
    GUID = LibC::GUID.new(0xe334bc12_u32, 0x3937_u16, 0x4e02_u16, StaticArray[0x85_u8, 0xeb_u8, 0xfc_u8, 0xf4_u8, 0xeb_u8, 0x30_u8, 0xd2_u8, 0xc8_u8])
    getter lpVtbl : IDCompositionSurfaceFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionSurfaceFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionSurfaceFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionSurfaceFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_surface(this : IDCompositionSurfaceFactory*, width : UInt32, height : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface.call(this, width, height, pixelFormat, alphaMode, surface)
    end
    def create_virtual_surface(this : IDCompositionSurfaceFactory*, initialWidth : UInt32, initialHeight : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, virtualSurface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_surface.call(this, initialWidth, initialHeight, pixelFormat, alphaMode, virtualSurface)
    end

  end

  @[Extern]
  struct IDCompositionVisual2Vtable
    getter query_interface : Proc(IDCompositionVisual2*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionVisual2*, UInt32)
    getter release : Proc(IDCompositionVisual2*, UInt32)
    getter set_offset_x_1 : Proc(IDCompositionVisual2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_x_2 : Proc(IDCompositionVisual2*, Float32, Win32cr::Foundation::HRESULT)
    getter set_offset_y_1 : Proc(IDCompositionVisual2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_y_2 : Proc(IDCompositionVisual2*, Float32, Win32cr::Foundation::HRESULT)
    getter set_transform_1 : Proc(IDCompositionVisual2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_transform_2 : Proc(IDCompositionVisual2*, Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*, Win32cr::Foundation::HRESULT)
    getter set_transform_parent : Proc(IDCompositionVisual2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_effect : Proc(IDCompositionVisual2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_bitmap_interpolation_mode : Proc(IDCompositionVisual2*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BITMAP_INTERPOLATION_MODE, Win32cr::Foundation::HRESULT)
    getter set_border_mode : Proc(IDCompositionVisual2*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BORDER_MODE, Win32cr::Foundation::HRESULT)
    getter set_clip_1 : Proc(IDCompositionVisual2*, Void*, Win32cr::Foundation::HRESULT)
    getter set_clip_2 : Proc(IDCompositionVisual2*, Win32cr::Graphics::Direct2D::Common::D2D_RECT_F*, Win32cr::Foundation::HRESULT)
    getter set_content : Proc(IDCompositionVisual2*, Void*, Win32cr::Foundation::HRESULT)
    getter add_visual : Proc(IDCompositionVisual2*, Void*, Win32cr::Foundation::BOOL, Void*, Win32cr::Foundation::HRESULT)
    getter remove_visual : Proc(IDCompositionVisual2*, Void*, Win32cr::Foundation::HRESULT)
    getter remove_all_visuals : Proc(IDCompositionVisual2*, Win32cr::Foundation::HRESULT)
    getter set_composite_mode : Proc(IDCompositionVisual2*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_COMPOSITE_MODE, Win32cr::Foundation::HRESULT)
    getter set_opacity_mode : Proc(IDCompositionVisual2*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_OPACITY_MODE, Win32cr::Foundation::HRESULT)
    getter set_back_face_visibility : Proc(IDCompositionVisual2*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BACKFACE_VISIBILITY, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_offset_x_1, @set_offset_x_2, @set_offset_y_1, @set_offset_y_2, @set_transform_1, @set_transform_2, @set_transform_parent, @set_effect, @set_bitmap_interpolation_mode, @set_border_mode, @set_clip_1, @set_clip_2, @set_content, @add_visual, @remove_visual, @remove_all_visuals, @set_composite_mode, @set_opacity_mode, @set_back_face_visibility)
    end
  end

  @[Extern]
  struct IDCompositionVisual2
    GUID = LibC::GUID.new(0xe8de1639_u32, 0x4331_u16, 0x4b26_u16, StaticArray[0xbc_u8, 0x5f_u8, 0x6a_u8, 0x32_u8, 0x1d_u8, 0x34_u8, 0x7a_u8, 0x85_u8])
    getter lpVtbl : IDCompositionVisual2Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionVisual2*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionVisual2*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionVisual2*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_offset_x_1(this : IDCompositionVisual2*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_1.call(this, animation)
    end
    def set_offset_x_2(this : IDCompositionVisual2*, offsetX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_2.call(this, offsetX)
    end
    def set_offset_y_1(this : IDCompositionVisual2*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_1.call(this, animation)
    end
    def set_offset_y_2(this : IDCompositionVisual2*, offsetY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_2.call(this, offsetY)
    end
    def set_transform_1(this : IDCompositionVisual2*, transform : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_1.call(this, transform)
    end
    def set_transform_2(this : IDCompositionVisual2*, matrix : Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_2.call(this, matrix)
    end
    def set_transform_parent(this : IDCompositionVisual2*, visual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_parent.call(this, visual)
    end
    def set_effect(this : IDCompositionVisual2*, effect : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_effect.call(this, effect)
    end
    def set_bitmap_interpolation_mode(this : IDCompositionVisual2*, interpolationMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BITMAP_INTERPOLATION_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bitmap_interpolation_mode.call(this, interpolationMode)
    end
    def set_border_mode(this : IDCompositionVisual2*, borderMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BORDER_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_border_mode.call(this, borderMode)
    end
    def set_clip_1(this : IDCompositionVisual2*, clip : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clip_1.call(this, clip)
    end
    def set_clip_2(this : IDCompositionVisual2*, rect : Win32cr::Graphics::Direct2D::Common::D2D_RECT_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clip_2.call(this, rect)
    end
    def set_content(this : IDCompositionVisual2*, content : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_content.call(this, content)
    end
    def add_visual(this : IDCompositionVisual2*, visual : Void*, insertAbove : Win32cr::Foundation::BOOL, referenceVisual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_visual.call(this, visual, insertAbove, referenceVisual)
    end
    def remove_visual(this : IDCompositionVisual2*, visual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_visual.call(this, visual)
    end
    def remove_all_visuals(this : IDCompositionVisual2*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_all_visuals.call(this)
    end
    def set_composite_mode(this : IDCompositionVisual2*, compositeMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_COMPOSITE_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composite_mode.call(this, compositeMode)
    end
    def set_opacity_mode(this : IDCompositionVisual2*, mode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_OPACITY_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_opacity_mode.call(this, mode)
    end
    def set_back_face_visibility(this : IDCompositionVisual2*, visibility : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BACKFACE_VISIBILITY) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_back_face_visibility.call(this, visibility)
    end

  end

  @[Extern]
  struct IDCompositionVisualDebugVtable
    getter query_interface : Proc(IDCompositionVisualDebug*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionVisualDebug*, UInt32)
    getter release : Proc(IDCompositionVisualDebug*, UInt32)
    getter set_offset_x_1 : Proc(IDCompositionVisualDebug*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_x_2 : Proc(IDCompositionVisualDebug*, Float32, Win32cr::Foundation::HRESULT)
    getter set_offset_y_1 : Proc(IDCompositionVisualDebug*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_y_2 : Proc(IDCompositionVisualDebug*, Float32, Win32cr::Foundation::HRESULT)
    getter set_transform_1 : Proc(IDCompositionVisualDebug*, Void*, Win32cr::Foundation::HRESULT)
    getter set_transform_2 : Proc(IDCompositionVisualDebug*, Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*, Win32cr::Foundation::HRESULT)
    getter set_transform_parent : Proc(IDCompositionVisualDebug*, Void*, Win32cr::Foundation::HRESULT)
    getter set_effect : Proc(IDCompositionVisualDebug*, Void*, Win32cr::Foundation::HRESULT)
    getter set_bitmap_interpolation_mode : Proc(IDCompositionVisualDebug*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BITMAP_INTERPOLATION_MODE, Win32cr::Foundation::HRESULT)
    getter set_border_mode : Proc(IDCompositionVisualDebug*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BORDER_MODE, Win32cr::Foundation::HRESULT)
    getter set_clip_1 : Proc(IDCompositionVisualDebug*, Void*, Win32cr::Foundation::HRESULT)
    getter set_clip_2 : Proc(IDCompositionVisualDebug*, Win32cr::Graphics::Direct2D::Common::D2D_RECT_F*, Win32cr::Foundation::HRESULT)
    getter set_content : Proc(IDCompositionVisualDebug*, Void*, Win32cr::Foundation::HRESULT)
    getter add_visual : Proc(IDCompositionVisualDebug*, Void*, Win32cr::Foundation::BOOL, Void*, Win32cr::Foundation::HRESULT)
    getter remove_visual : Proc(IDCompositionVisualDebug*, Void*, Win32cr::Foundation::HRESULT)
    getter remove_all_visuals : Proc(IDCompositionVisualDebug*, Win32cr::Foundation::HRESULT)
    getter set_composite_mode : Proc(IDCompositionVisualDebug*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_COMPOSITE_MODE, Win32cr::Foundation::HRESULT)
    getter set_opacity_mode : Proc(IDCompositionVisualDebug*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_OPACITY_MODE, Win32cr::Foundation::HRESULT)
    getter set_back_face_visibility : Proc(IDCompositionVisualDebug*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BACKFACE_VISIBILITY, Win32cr::Foundation::HRESULT)
    getter enable_heat_map : Proc(IDCompositionVisualDebug*, Win32cr::Graphics::Direct2D::Common::D2D1_COLOR_F*, Win32cr::Foundation::HRESULT)
    getter disable_heat_map : Proc(IDCompositionVisualDebug*, Win32cr::Foundation::HRESULT)
    getter enable_redraw_regions : Proc(IDCompositionVisualDebug*, Win32cr::Foundation::HRESULT)
    getter disable_redraw_regions : Proc(IDCompositionVisualDebug*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_offset_x_1, @set_offset_x_2, @set_offset_y_1, @set_offset_y_2, @set_transform_1, @set_transform_2, @set_transform_parent, @set_effect, @set_bitmap_interpolation_mode, @set_border_mode, @set_clip_1, @set_clip_2, @set_content, @add_visual, @remove_visual, @remove_all_visuals, @set_composite_mode, @set_opacity_mode, @set_back_face_visibility, @enable_heat_map, @disable_heat_map, @enable_redraw_regions, @disable_redraw_regions)
    end
  end

  @[Extern]
  struct IDCompositionVisualDebug
    GUID = LibC::GUID.new(0xfed2b808_u32, 0x5eb4_u16, 0x43a0_u16, StaticArray[0xae_u8, 0xa3_u8, 0x35_u8, 0xf6_u8, 0x52_u8, 0x80_u8, 0xf9_u8, 0x1b_u8])
    getter lpVtbl : IDCompositionVisualDebugVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionVisualDebug*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionVisualDebug*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionVisualDebug*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_offset_x_1(this : IDCompositionVisualDebug*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_1.call(this, animation)
    end
    def set_offset_x_2(this : IDCompositionVisualDebug*, offsetX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_2.call(this, offsetX)
    end
    def set_offset_y_1(this : IDCompositionVisualDebug*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_1.call(this, animation)
    end
    def set_offset_y_2(this : IDCompositionVisualDebug*, offsetY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_2.call(this, offsetY)
    end
    def set_transform_1(this : IDCompositionVisualDebug*, transform : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_1.call(this, transform)
    end
    def set_transform_2(this : IDCompositionVisualDebug*, matrix : Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_2.call(this, matrix)
    end
    def set_transform_parent(this : IDCompositionVisualDebug*, visual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_parent.call(this, visual)
    end
    def set_effect(this : IDCompositionVisualDebug*, effect : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_effect.call(this, effect)
    end
    def set_bitmap_interpolation_mode(this : IDCompositionVisualDebug*, interpolationMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BITMAP_INTERPOLATION_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bitmap_interpolation_mode.call(this, interpolationMode)
    end
    def set_border_mode(this : IDCompositionVisualDebug*, borderMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BORDER_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_border_mode.call(this, borderMode)
    end
    def set_clip_1(this : IDCompositionVisualDebug*, clip : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clip_1.call(this, clip)
    end
    def set_clip_2(this : IDCompositionVisualDebug*, rect : Win32cr::Graphics::Direct2D::Common::D2D_RECT_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clip_2.call(this, rect)
    end
    def set_content(this : IDCompositionVisualDebug*, content : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_content.call(this, content)
    end
    def add_visual(this : IDCompositionVisualDebug*, visual : Void*, insertAbove : Win32cr::Foundation::BOOL, referenceVisual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_visual.call(this, visual, insertAbove, referenceVisual)
    end
    def remove_visual(this : IDCompositionVisualDebug*, visual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_visual.call(this, visual)
    end
    def remove_all_visuals(this : IDCompositionVisualDebug*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_all_visuals.call(this)
    end
    def set_composite_mode(this : IDCompositionVisualDebug*, compositeMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_COMPOSITE_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composite_mode.call(this, compositeMode)
    end
    def set_opacity_mode(this : IDCompositionVisualDebug*, mode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_OPACITY_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_opacity_mode.call(this, mode)
    end
    def set_back_face_visibility(this : IDCompositionVisualDebug*, visibility : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BACKFACE_VISIBILITY) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_back_face_visibility.call(this, visibility)
    end
    def enable_heat_map(this : IDCompositionVisualDebug*, color : Win32cr::Graphics::Direct2D::Common::D2D1_COLOR_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enable_heat_map.call(this, color)
    end
    def disable_heat_map(this : IDCompositionVisualDebug*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disable_heat_map.call(this)
    end
    def enable_redraw_regions(this : IDCompositionVisualDebug*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enable_redraw_regions.call(this)
    end
    def disable_redraw_regions(this : IDCompositionVisualDebug*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disable_redraw_regions.call(this)
    end

  end

  @[Extern]
  struct IDCompositionVisual3Vtable
    getter query_interface : Proc(IDCompositionVisual3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionVisual3*, UInt32)
    getter release : Proc(IDCompositionVisual3*, UInt32)
    getter set_offset_x_1 : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_x_2 : Proc(IDCompositionVisual3*, Float32, Win32cr::Foundation::HRESULT)
    getter set_offset_y_1 : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_y_2 : Proc(IDCompositionVisual3*, Float32, Win32cr::Foundation::HRESULT)
    getter set_transform_1 : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter set_transform_2 : Proc(IDCompositionVisual3*, Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*, Win32cr::Foundation::HRESULT)
    getter set_transform_parent : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter set_effect : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter set_bitmap_interpolation_mode : Proc(IDCompositionVisual3*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BITMAP_INTERPOLATION_MODE, Win32cr::Foundation::HRESULT)
    getter set_border_mode : Proc(IDCompositionVisual3*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BORDER_MODE, Win32cr::Foundation::HRESULT)
    getter set_clip_1 : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter set_clip_2 : Proc(IDCompositionVisual3*, Win32cr::Graphics::Direct2D::Common::D2D_RECT_F*, Win32cr::Foundation::HRESULT)
    getter set_content : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter add_visual : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::BOOL, Void*, Win32cr::Foundation::HRESULT)
    getter remove_visual : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter remove_all_visuals : Proc(IDCompositionVisual3*, Win32cr::Foundation::HRESULT)
    getter set_composite_mode : Proc(IDCompositionVisual3*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_COMPOSITE_MODE, Win32cr::Foundation::HRESULT)
    getter set_opacity_mode : Proc(IDCompositionVisual3*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_OPACITY_MODE, Win32cr::Foundation::HRESULT)
    getter set_back_face_visibility : Proc(IDCompositionVisual3*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_BACKFACE_VISIBILITY, Win32cr::Foundation::HRESULT)
    getter enable_heat_map : Proc(IDCompositionVisual3*, Win32cr::Graphics::Direct2D::Common::D2D1_COLOR_F*, Win32cr::Foundation::HRESULT)
    getter disable_heat_map : Proc(IDCompositionVisual3*, Win32cr::Foundation::HRESULT)
    getter enable_redraw_regions : Proc(IDCompositionVisual3*, Win32cr::Foundation::HRESULT)
    getter disable_redraw_regions : Proc(IDCompositionVisual3*, Win32cr::Foundation::HRESULT)
    getter set_depth_mode : Proc(IDCompositionVisual3*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_DEPTH_MODE, Win32cr::Foundation::HRESULT)
    getter set_offset_z_1 : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter set_offset_z_2 : Proc(IDCompositionVisual3*, Float32, Win32cr::Foundation::HRESULT)
    getter set_opacity_1 : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter set_opacity_2 : Proc(IDCompositionVisual3*, Float32, Win32cr::Foundation::HRESULT)
    getter set_transform_3 : Proc(IDCompositionVisual3*, Void*, Win32cr::Foundation::HRESULT)
    getter set_transform_4 : Proc(IDCompositionVisual3*, Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_4X4_F*, Win32cr::Foundation::HRESULT)
    getter set_visible : Proc(IDCompositionVisual3*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_offset_x_1, @set_offset_x_2, @set_offset_y_1, @set_offset_y_2, @set_transform_1, @set_transform_2, @set_transform_parent, @set_effect, @set_bitmap_interpolation_mode, @set_border_mode, @set_clip_1, @set_clip_2, @set_content, @add_visual, @remove_visual, @remove_all_visuals, @set_composite_mode, @set_opacity_mode, @set_back_face_visibility, @enable_heat_map, @disable_heat_map, @enable_redraw_regions, @disable_redraw_regions, @set_depth_mode, @set_offset_z_1, @set_offset_z_2, @set_opacity_1, @set_opacity_2, @set_transform_3, @set_transform_4, @set_visible)
    end
  end

  @[Extern]
  struct IDCompositionVisual3
    GUID = LibC::GUID.new(0x2775f462_u32, 0xb6c1_u16, 0x4015_u16, StaticArray[0xb0_u8, 0xbe_u8, 0xb3_u8, 0xe7_u8, 0xd6_u8, 0xa4_u8, 0x97_u8, 0x6d_u8])
    getter lpVtbl : IDCompositionVisual3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionVisual3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionVisual3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionVisual3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_offset_x_1(this : IDCompositionVisual3*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_1.call(this, animation)
    end
    def set_offset_x_2(this : IDCompositionVisual3*, offsetX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_x_2.call(this, offsetX)
    end
    def set_offset_y_1(this : IDCompositionVisual3*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_1.call(this, animation)
    end
    def set_offset_y_2(this : IDCompositionVisual3*, offsetY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_y_2.call(this, offsetY)
    end
    def set_transform_1(this : IDCompositionVisual3*, transform : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_1.call(this, transform)
    end
    def set_transform_2(this : IDCompositionVisual3*, matrix : Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_2.call(this, matrix)
    end
    def set_transform_parent(this : IDCompositionVisual3*, visual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_parent.call(this, visual)
    end
    def set_effect(this : IDCompositionVisual3*, effect : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_effect.call(this, effect)
    end
    def set_bitmap_interpolation_mode(this : IDCompositionVisual3*, interpolationMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BITMAP_INTERPOLATION_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_bitmap_interpolation_mode.call(this, interpolationMode)
    end
    def set_border_mode(this : IDCompositionVisual3*, borderMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BORDER_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_border_mode.call(this, borderMode)
    end
    def set_clip_1(this : IDCompositionVisual3*, clip : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clip_1.call(this, clip)
    end
    def set_clip_2(this : IDCompositionVisual3*, rect : Win32cr::Graphics::Direct2D::Common::D2D_RECT_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clip_2.call(this, rect)
    end
    def set_content(this : IDCompositionVisual3*, content : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_content.call(this, content)
    end
    def add_visual(this : IDCompositionVisual3*, visual : Void*, insertAbove : Win32cr::Foundation::BOOL, referenceVisual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_visual.call(this, visual, insertAbove, referenceVisual)
    end
    def remove_visual(this : IDCompositionVisual3*, visual : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_visual.call(this, visual)
    end
    def remove_all_visuals(this : IDCompositionVisual3*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_all_visuals.call(this)
    end
    def set_composite_mode(this : IDCompositionVisual3*, compositeMode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_COMPOSITE_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_composite_mode.call(this, compositeMode)
    end
    def set_opacity_mode(this : IDCompositionVisual3*, mode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_OPACITY_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_opacity_mode.call(this, mode)
    end
    def set_back_face_visibility(this : IDCompositionVisual3*, visibility : Win32cr::Graphics::DirectComposition::DCOMPOSITION_BACKFACE_VISIBILITY) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_back_face_visibility.call(this, visibility)
    end
    def enable_heat_map(this : IDCompositionVisual3*, color : Win32cr::Graphics::Direct2D::Common::D2D1_COLOR_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enable_heat_map.call(this, color)
    end
    def disable_heat_map(this : IDCompositionVisual3*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disable_heat_map.call(this)
    end
    def enable_redraw_regions(this : IDCompositionVisual3*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enable_redraw_regions.call(this)
    end
    def disable_redraw_regions(this : IDCompositionVisual3*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.disable_redraw_regions.call(this)
    end
    def set_depth_mode(this : IDCompositionVisual3*, mode : Win32cr::Graphics::DirectComposition::DCOMPOSITION_DEPTH_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_depth_mode.call(this, mode)
    end
    def set_offset_z_1(this : IDCompositionVisual3*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_z_1.call(this, animation)
    end
    def set_offset_z_2(this : IDCompositionVisual3*, offsetZ : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset_z_2.call(this, offsetZ)
    end
    def set_opacity_1(this : IDCompositionVisual3*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_opacity_1.call(this, animation)
    end
    def set_opacity_2(this : IDCompositionVisual3*, opacity : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_opacity_2.call(this, opacity)
    end
    def set_transform_3(this : IDCompositionVisual3*, transform : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_3.call(this, transform)
    end
    def set_transform_4(this : IDCompositionVisual3*, matrix : Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_4X4_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_4.call(this, matrix)
    end
    def set_visible(this : IDCompositionVisual3*, visible : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_visible.call(this, visible)
    end

  end

  @[Extern]
  struct IDCompositionDevice3Vtable
    getter query_interface : Proc(IDCompositionDevice3*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionDevice3*, UInt32)
    getter release : Proc(IDCompositionDevice3*, UInt32)
    getter commit : Proc(IDCompositionDevice3*, Win32cr::Foundation::HRESULT)
    getter wait_for_commit_completion : Proc(IDCompositionDevice3*, Win32cr::Foundation::HRESULT)
    getter get_frame_statistics : Proc(IDCompositionDevice3*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*, Win32cr::Foundation::HRESULT)
    getter create_visual : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface_factory : Proc(IDCompositionDevice3*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface : Proc(IDCompositionDevice3*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_virtual_surface : Proc(IDCompositionDevice3*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_skew_transform : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform_group : Proc(IDCompositionDevice3*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform3_d : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform3_d : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform3_d : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform3_d : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform3_d_group : Proc(IDCompositionDevice3*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_effect_group : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rectangle_clip : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_animation : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_gaussian_blur_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_brightness_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_color_matrix_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_shadow_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_hue_rotation_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_saturation_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_turbulence_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_linear_transfer_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_table_transfer_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_composite_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_blend_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_arithmetic_composite_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    getter create_affine_transform2_d_effect : Proc(IDCompositionDevice3*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @commit, @wait_for_commit_completion, @get_frame_statistics, @create_visual, @create_surface_factory, @create_surface, @create_virtual_surface, @create_translate_transform, @create_scale_transform, @create_rotate_transform, @create_skew_transform, @create_matrix_transform, @create_transform_group, @create_translate_transform3_d, @create_scale_transform3_d, @create_rotate_transform3_d, @create_matrix_transform3_d, @create_transform3_d_group, @create_effect_group, @create_rectangle_clip, @create_animation, @create_gaussian_blur_effect, @create_brightness_effect, @create_color_matrix_effect, @create_shadow_effect, @create_hue_rotation_effect, @create_saturation_effect, @create_turbulence_effect, @create_linear_transfer_effect, @create_table_transfer_effect, @create_composite_effect, @create_blend_effect, @create_arithmetic_composite_effect, @create_affine_transform2_d_effect)
    end
  end

  @[Extern]
  struct IDCompositionDevice3
    GUID = LibC::GUID.new(0x987cb06_u32, 0xf916_u16, 0x48bf_u16, StaticArray[0x8d_u8, 0x35_u8, 0xce_u8, 0x76_u8, 0x41_u8, 0x78_u8, 0x1b_u8, 0xd9_u8])
    getter lpVtbl : IDCompositionDevice3Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionDevice3*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionDevice3*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionDevice3*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def commit(this : IDCompositionDevice3*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this)
    end
    def wait_for_commit_completion(this : IDCompositionDevice3*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_commit_completion.call(this)
    end
    def get_frame_statistics(this : IDCompositionDevice3*, statistics : Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_frame_statistics.call(this, statistics)
    end
    def create_visual(this : IDCompositionDevice3*, visual : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_visual.call(this, visual)
    end
    def create_surface_factory(this : IDCompositionDevice3*, renderingDevice : Void*, surfaceFactory : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface_factory.call(this, renderingDevice, surfaceFactory)
    end
    def create_surface(this : IDCompositionDevice3*, width : UInt32, height : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface.call(this, width, height, pixelFormat, alphaMode, surface)
    end
    def create_virtual_surface(this : IDCompositionDevice3*, initialWidth : UInt32, initialHeight : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, virtualSurface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_surface.call(this, initialWidth, initialHeight, pixelFormat, alphaMode, virtualSurface)
    end
    def create_translate_transform(this : IDCompositionDevice3*, translateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform.call(this, translateTransform)
    end
    def create_scale_transform(this : IDCompositionDevice3*, scaleTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform.call(this, scaleTransform)
    end
    def create_rotate_transform(this : IDCompositionDevice3*, rotateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform.call(this, rotateTransform)
    end
    def create_skew_transform(this : IDCompositionDevice3*, skewTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_skew_transform.call(this, skewTransform)
    end
    def create_matrix_transform(this : IDCompositionDevice3*, matrixTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform.call(this, matrixTransform)
    end
    def create_transform_group(this : IDCompositionDevice3*, transforms : Void**, elements : UInt32, transformGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform_group.call(this, transforms, elements, transformGroup)
    end
    def create_translate_transform3_d(this : IDCompositionDevice3*, translateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform3_d.call(this, translateTransform3D)
    end
    def create_scale_transform3_d(this : IDCompositionDevice3*, scaleTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform3_d.call(this, scaleTransform3D)
    end
    def create_rotate_transform3_d(this : IDCompositionDevice3*, rotateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform3_d.call(this, rotateTransform3D)
    end
    def create_matrix_transform3_d(this : IDCompositionDevice3*, matrixTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform3_d.call(this, matrixTransform3D)
    end
    def create_transform3_d_group(this : IDCompositionDevice3*, transforms3D : Void**, elements : UInt32, transform3DGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform3_d_group.call(this, transforms3D, elements, transform3DGroup)
    end
    def create_effect_group(this : IDCompositionDevice3*, effectGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_effect_group.call(this, effectGroup)
    end
    def create_rectangle_clip(this : IDCompositionDevice3*, clip : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rectangle_clip.call(this, clip)
    end
    def create_animation(this : IDCompositionDevice3*, animation : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_animation.call(this, animation)
    end
    def create_gaussian_blur_effect(this : IDCompositionDevice3*, gaussianBlurEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_gaussian_blur_effect.call(this, gaussianBlurEffect)
    end
    def create_brightness_effect(this : IDCompositionDevice3*, brightnessEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_brightness_effect.call(this, brightnessEffect)
    end
    def create_color_matrix_effect(this : IDCompositionDevice3*, colorMatrixEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_color_matrix_effect.call(this, colorMatrixEffect)
    end
    def create_shadow_effect(this : IDCompositionDevice3*, shadowEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_shadow_effect.call(this, shadowEffect)
    end
    def create_hue_rotation_effect(this : IDCompositionDevice3*, hueRotationEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_hue_rotation_effect.call(this, hueRotationEffect)
    end
    def create_saturation_effect(this : IDCompositionDevice3*, saturationEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_saturation_effect.call(this, saturationEffect)
    end
    def create_turbulence_effect(this : IDCompositionDevice3*, turbulenceEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_turbulence_effect.call(this, turbulenceEffect)
    end
    def create_linear_transfer_effect(this : IDCompositionDevice3*, linearTransferEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_linear_transfer_effect.call(this, linearTransferEffect)
    end
    def create_table_transfer_effect(this : IDCompositionDevice3*, tableTransferEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_table_transfer_effect.call(this, tableTransferEffect)
    end
    def create_composite_effect(this : IDCompositionDevice3*, compositeEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_composite_effect.call(this, compositeEffect)
    end
    def create_blend_effect(this : IDCompositionDevice3*, blendEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_blend_effect.call(this, blendEffect)
    end
    def create_arithmetic_composite_effect(this : IDCompositionDevice3*, arithmeticCompositeEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_arithmetic_composite_effect.call(this, arithmeticCompositeEffect)
    end
    def create_affine_transform2_d_effect(this : IDCompositionDevice3*, affineTransform2dEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_affine_transform2_d_effect.call(this, affineTransform2dEffect)
    end

  end

  @[Extern]
  struct IDCompositionFilterEffectVtable
    getter query_interface : Proc(IDCompositionFilterEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionFilterEffect*, UInt32)
    getter release : Proc(IDCompositionFilterEffect*, UInt32)
    getter set_input : Proc(IDCompositionFilterEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input)
    end
  end

  @[Extern]
  struct IDCompositionFilterEffect
    GUID = LibC::GUID.new(0x30c421d5_u32, 0x8cb2_u16, 0x4e9f_u16, StaticArray[0xb1_u8, 0x33_u8, 0x37_u8, 0xbe_u8, 0x27_u8, 0xd_u8, 0x4a_u8, 0xc2_u8])
    getter lpVtbl : IDCompositionFilterEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionFilterEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionFilterEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionFilterEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionFilterEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end

  end

  @[Extern]
  struct IDCompositionGaussianBlurEffectVtable
    getter query_interface : Proc(IDCompositionGaussianBlurEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionGaussianBlurEffect*, UInt32)
    getter release : Proc(IDCompositionGaussianBlurEffect*, UInt32)
    getter set_input : Proc(IDCompositionGaussianBlurEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_standard_deviation_1 : Proc(IDCompositionGaussianBlurEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_standard_deviation_2 : Proc(IDCompositionGaussianBlurEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_border_mode : Proc(IDCompositionGaussianBlurEffect*, Win32cr::Graphics::Direct2D::Common::D2D1_BORDER_MODE, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_standard_deviation_1, @set_standard_deviation_2, @set_border_mode)
    end
  end

  @[Extern]
  struct IDCompositionGaussianBlurEffect
    GUID = LibC::GUID.new(0x45d4d0b7_u32, 0x1bd4_u16, 0x454e_u16, StaticArray[0x88_u8, 0x94_u8, 0x2b_u8, 0xfa_u8, 0x68_u8, 0x44_u8, 0x30_u8, 0x33_u8])
    getter lpVtbl : IDCompositionGaussianBlurEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionGaussianBlurEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionGaussianBlurEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionGaussianBlurEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionGaussianBlurEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_standard_deviation_1(this : IDCompositionGaussianBlurEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_standard_deviation_1.call(this, animation)
    end
    def set_standard_deviation_2(this : IDCompositionGaussianBlurEffect*, amount : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_standard_deviation_2.call(this, amount)
    end
    def set_border_mode(this : IDCompositionGaussianBlurEffect*, mode : Win32cr::Graphics::Direct2D::Common::D2D1_BORDER_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_border_mode.call(this, mode)
    end

  end

  @[Extern]
  struct IDCompositionBrightnessEffectVtable
    getter query_interface : Proc(IDCompositionBrightnessEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionBrightnessEffect*, UInt32)
    getter release : Proc(IDCompositionBrightnessEffect*, UInt32)
    getter set_input : Proc(IDCompositionBrightnessEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_white_point : Proc(IDCompositionBrightnessEffect*, Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_2F*, Win32cr::Foundation::HRESULT)
    getter set_black_point : Proc(IDCompositionBrightnessEffect*, Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_2F*, Win32cr::Foundation::HRESULT)
    getter set_white_point_x_1 : Proc(IDCompositionBrightnessEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_white_point_x_2 : Proc(IDCompositionBrightnessEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_white_point_y_1 : Proc(IDCompositionBrightnessEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_white_point_y_2 : Proc(IDCompositionBrightnessEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_black_point_x_1 : Proc(IDCompositionBrightnessEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_black_point_x_2 : Proc(IDCompositionBrightnessEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_black_point_y_1 : Proc(IDCompositionBrightnessEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_black_point_y_2 : Proc(IDCompositionBrightnessEffect*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_white_point, @set_black_point, @set_white_point_x_1, @set_white_point_x_2, @set_white_point_y_1, @set_white_point_y_2, @set_black_point_x_1, @set_black_point_x_2, @set_black_point_y_1, @set_black_point_y_2)
    end
  end

  @[Extern]
  struct IDCompositionBrightnessEffect
    GUID = LibC::GUID.new(0x6027496e_u32, 0xcb3a_u16, 0x49ab_u16, StaticArray[0x93_u8, 0x4f_u8, 0xd7_u8, 0x98_u8, 0xda_u8, 0x4f_u8, 0x7d_u8, 0xa6_u8])
    getter lpVtbl : IDCompositionBrightnessEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionBrightnessEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionBrightnessEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionBrightnessEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionBrightnessEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_white_point(this : IDCompositionBrightnessEffect*, whitePoint : Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_2F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_white_point.call(this, whitePoint)
    end
    def set_black_point(this : IDCompositionBrightnessEffect*, blackPoint : Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_2F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_black_point.call(this, blackPoint)
    end
    def set_white_point_x_1(this : IDCompositionBrightnessEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_white_point_x_1.call(this, animation)
    end
    def set_white_point_x_2(this : IDCompositionBrightnessEffect*, whitePointX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_white_point_x_2.call(this, whitePointX)
    end
    def set_white_point_y_1(this : IDCompositionBrightnessEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_white_point_y_1.call(this, animation)
    end
    def set_white_point_y_2(this : IDCompositionBrightnessEffect*, whitePointY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_white_point_y_2.call(this, whitePointY)
    end
    def set_black_point_x_1(this : IDCompositionBrightnessEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_black_point_x_1.call(this, animation)
    end
    def set_black_point_x_2(this : IDCompositionBrightnessEffect*, blackPointX : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_black_point_x_2.call(this, blackPointX)
    end
    def set_black_point_y_1(this : IDCompositionBrightnessEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_black_point_y_1.call(this, animation)
    end
    def set_black_point_y_2(this : IDCompositionBrightnessEffect*, blackPointY : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_black_point_y_2.call(this, blackPointY)
    end

  end

  @[Extern]
  struct IDCompositionColorMatrixEffectVtable
    getter query_interface : Proc(IDCompositionColorMatrixEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionColorMatrixEffect*, UInt32)
    getter release : Proc(IDCompositionColorMatrixEffect*, UInt32)
    getter set_input : Proc(IDCompositionColorMatrixEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_matrix : Proc(IDCompositionColorMatrixEffect*, Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_5X4_F*, Win32cr::Foundation::HRESULT)
    getter set_matrix_element_1 : Proc(IDCompositionColorMatrixEffect*, Int32, Int32, Void*, Win32cr::Foundation::HRESULT)
    getter set_matrix_element_2 : Proc(IDCompositionColorMatrixEffect*, Int32, Int32, Float32, Win32cr::Foundation::HRESULT)
    getter set_alpha_mode : Proc(IDCompositionColorMatrixEffect*, Win32cr::Graphics::Direct2D::Common::D2D1_COLORMATRIX_ALPHA_MODE, Win32cr::Foundation::HRESULT)
    getter set_clamp_output : Proc(IDCompositionColorMatrixEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_matrix, @set_matrix_element_1, @set_matrix_element_2, @set_alpha_mode, @set_clamp_output)
    end
  end

  @[Extern]
  struct IDCompositionColorMatrixEffect
    GUID = LibC::GUID.new(0xc1170a22_u32, 0x3ce2_u16, 0x4966_u16, StaticArray[0x90_u8, 0xd4_u8, 0x55_u8, 0x40_u8, 0x8b_u8, 0xfc_u8, 0x84_u8, 0xc4_u8])
    getter lpVtbl : IDCompositionColorMatrixEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionColorMatrixEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionColorMatrixEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionColorMatrixEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionColorMatrixEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_matrix(this : IDCompositionColorMatrixEffect*, matrix : Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_5X4_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_matrix.call(this, matrix)
    end
    def set_matrix_element_1(this : IDCompositionColorMatrixEffect*, row : Int32, column : Int32, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_matrix_element_1.call(this, row, column, animation)
    end
    def set_matrix_element_2(this : IDCompositionColorMatrixEffect*, row : Int32, column : Int32, value : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_matrix_element_2.call(this, row, column, value)
    end
    def set_alpha_mode(this : IDCompositionColorMatrixEffect*, mode : Win32cr::Graphics::Direct2D::Common::D2D1_COLORMATRIX_ALPHA_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_mode.call(this, mode)
    end
    def set_clamp_output(this : IDCompositionColorMatrixEffect*, clamp : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clamp_output.call(this, clamp)
    end

  end

  @[Extern]
  struct IDCompositionShadowEffectVtable
    getter query_interface : Proc(IDCompositionShadowEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionShadowEffect*, UInt32)
    getter release : Proc(IDCompositionShadowEffect*, UInt32)
    getter set_input : Proc(IDCompositionShadowEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_standard_deviation_1 : Proc(IDCompositionShadowEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_standard_deviation_2 : Proc(IDCompositionShadowEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_color : Proc(IDCompositionShadowEffect*, Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_4F*, Win32cr::Foundation::HRESULT)
    getter set_red_1 : Proc(IDCompositionShadowEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_red_2 : Proc(IDCompositionShadowEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_green_1 : Proc(IDCompositionShadowEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_green_2 : Proc(IDCompositionShadowEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_blue_1 : Proc(IDCompositionShadowEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_blue_2 : Proc(IDCompositionShadowEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_alpha_1 : Proc(IDCompositionShadowEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_alpha_2 : Proc(IDCompositionShadowEffect*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_standard_deviation_1, @set_standard_deviation_2, @set_color, @set_red_1, @set_red_2, @set_green_1, @set_green_2, @set_blue_1, @set_blue_2, @set_alpha_1, @set_alpha_2)
    end
  end

  @[Extern]
  struct IDCompositionShadowEffect
    GUID = LibC::GUID.new(0x4ad18ac0_u32, 0xcfd2_u16, 0x4c2f_u16, StaticArray[0xbb_u8, 0x62_u8, 0x96_u8, 0xe5_u8, 0x4f_u8, 0xdb_u8, 0x68_u8, 0x79_u8])
    getter lpVtbl : IDCompositionShadowEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionShadowEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionShadowEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionShadowEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionShadowEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_standard_deviation_1(this : IDCompositionShadowEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_standard_deviation_1.call(this, animation)
    end
    def set_standard_deviation_2(this : IDCompositionShadowEffect*, amount : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_standard_deviation_2.call(this, amount)
    end
    def set_color(this : IDCompositionShadowEffect*, color : Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_4F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_color.call(this, color)
    end
    def set_red_1(this : IDCompositionShadowEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_1.call(this, animation)
    end
    def set_red_2(this : IDCompositionShadowEffect*, amount : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_2.call(this, amount)
    end
    def set_green_1(this : IDCompositionShadowEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_1.call(this, animation)
    end
    def set_green_2(this : IDCompositionShadowEffect*, amount : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_2.call(this, amount)
    end
    def set_blue_1(this : IDCompositionShadowEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_1.call(this, animation)
    end
    def set_blue_2(this : IDCompositionShadowEffect*, amount : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_2.call(this, amount)
    end
    def set_alpha_1(this : IDCompositionShadowEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_1.call(this, animation)
    end
    def set_alpha_2(this : IDCompositionShadowEffect*, amount : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_2.call(this, amount)
    end

  end

  @[Extern]
  struct IDCompositionHueRotationEffectVtable
    getter query_interface : Proc(IDCompositionHueRotationEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionHueRotationEffect*, UInt32)
    getter release : Proc(IDCompositionHueRotationEffect*, UInt32)
    getter set_input : Proc(IDCompositionHueRotationEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_angle_1 : Proc(IDCompositionHueRotationEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_angle_2 : Proc(IDCompositionHueRotationEffect*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_angle_1, @set_angle_2)
    end
  end

  @[Extern]
  struct IDCompositionHueRotationEffect
    GUID = LibC::GUID.new(0x6db9f920_u32, 0x770_u16, 0x4781_u16, StaticArray[0xb0_u8, 0xc6_u8, 0x38_u8, 0x19_u8, 0x12_u8, 0xf9_u8, 0xd1_u8, 0x67_u8])
    getter lpVtbl : IDCompositionHueRotationEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionHueRotationEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionHueRotationEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionHueRotationEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionHueRotationEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_angle_1(this : IDCompositionHueRotationEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_angle_1.call(this, animation)
    end
    def set_angle_2(this : IDCompositionHueRotationEffect*, amountDegrees : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_angle_2.call(this, amountDegrees)
    end

  end

  @[Extern]
  struct IDCompositionSaturationEffectVtable
    getter query_interface : Proc(IDCompositionSaturationEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionSaturationEffect*, UInt32)
    getter release : Proc(IDCompositionSaturationEffect*, UInt32)
    getter set_input : Proc(IDCompositionSaturationEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_saturation_1 : Proc(IDCompositionSaturationEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_saturation_2 : Proc(IDCompositionSaturationEffect*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_saturation_1, @set_saturation_2)
    end
  end

  @[Extern]
  struct IDCompositionSaturationEffect
    GUID = LibC::GUID.new(0xa08debda_u32, 0x3258_u16, 0x4fa4_u16, StaticArray[0x9f_u8, 0x16_u8, 0x91_u8, 0x74_u8, 0xd3_u8, 0xfe_u8, 0x93_u8, 0xb1_u8])
    getter lpVtbl : IDCompositionSaturationEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionSaturationEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionSaturationEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionSaturationEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionSaturationEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_saturation_1(this : IDCompositionSaturationEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_saturation_1.call(this, animation)
    end
    def set_saturation_2(this : IDCompositionSaturationEffect*, ratio : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_saturation_2.call(this, ratio)
    end

  end

  @[Extern]
  struct IDCompositionTurbulenceEffectVtable
    getter query_interface : Proc(IDCompositionTurbulenceEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionTurbulenceEffect*, UInt32)
    getter release : Proc(IDCompositionTurbulenceEffect*, UInt32)
    getter set_input : Proc(IDCompositionTurbulenceEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_offset : Proc(IDCompositionTurbulenceEffect*, Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_2F*, Win32cr::Foundation::HRESULT)
    getter set_base_frequency : Proc(IDCompositionTurbulenceEffect*, Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_2F*, Win32cr::Foundation::HRESULT)
    getter set_size : Proc(IDCompositionTurbulenceEffect*, Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_2F*, Win32cr::Foundation::HRESULT)
    getter set_num_octaves : Proc(IDCompositionTurbulenceEffect*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_seed : Proc(IDCompositionTurbulenceEffect*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_noise : Proc(IDCompositionTurbulenceEffect*, Win32cr::Graphics::Direct2D::Common::D2D1_TURBULENCE_NOISE, Win32cr::Foundation::HRESULT)
    getter set_stitchable : Proc(IDCompositionTurbulenceEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_offset, @set_base_frequency, @set_size, @set_num_octaves, @set_seed, @set_noise, @set_stitchable)
    end
  end

  @[Extern]
  struct IDCompositionTurbulenceEffect
    GUID = LibC::GUID.new(0xa6a55bda_u32, 0xc09c_u16, 0x49f3_u16, StaticArray[0x91_u8, 0x93_u8, 0xa4_u8, 0x19_u8, 0x22_u8, 0xc8_u8, 0x97_u8, 0x15_u8])
    getter lpVtbl : IDCompositionTurbulenceEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionTurbulenceEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionTurbulenceEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionTurbulenceEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionTurbulenceEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_offset(this : IDCompositionTurbulenceEffect*, offset : Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_2F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_offset.call(this, offset)
    end
    def set_base_frequency(this : IDCompositionTurbulenceEffect*, frequency : Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_2F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_base_frequency.call(this, frequency)
    end
    def set_size(this : IDCompositionTurbulenceEffect*, size : Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_2F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_size.call(this, size)
    end
    def set_num_octaves(this : IDCompositionTurbulenceEffect*, numOctaves : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_num_octaves.call(this, numOctaves)
    end
    def set_seed(this : IDCompositionTurbulenceEffect*, seed : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_seed.call(this, seed)
    end
    def set_noise(this : IDCompositionTurbulenceEffect*, noise : Win32cr::Graphics::Direct2D::Common::D2D1_TURBULENCE_NOISE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_noise.call(this, noise)
    end
    def set_stitchable(this : IDCompositionTurbulenceEffect*, stitchable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_stitchable.call(this, stitchable)
    end

  end

  @[Extern]
  struct IDCompositionLinearTransferEffectVtable
    getter query_interface : Proc(IDCompositionLinearTransferEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionLinearTransferEffect*, UInt32)
    getter release : Proc(IDCompositionLinearTransferEffect*, UInt32)
    getter set_input : Proc(IDCompositionLinearTransferEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_red_y_intercept_1 : Proc(IDCompositionLinearTransferEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_red_y_intercept_2 : Proc(IDCompositionLinearTransferEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_red_slope_1 : Proc(IDCompositionLinearTransferEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_red_slope_2 : Proc(IDCompositionLinearTransferEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_red_disable : Proc(IDCompositionLinearTransferEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_green_y_intercept_1 : Proc(IDCompositionLinearTransferEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_green_y_intercept_2 : Proc(IDCompositionLinearTransferEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_green_slope_1 : Proc(IDCompositionLinearTransferEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_green_slope_2 : Proc(IDCompositionLinearTransferEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_green_disable : Proc(IDCompositionLinearTransferEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_blue_y_intercept_1 : Proc(IDCompositionLinearTransferEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_blue_y_intercept_2 : Proc(IDCompositionLinearTransferEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_blue_slope_1 : Proc(IDCompositionLinearTransferEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_blue_slope_2 : Proc(IDCompositionLinearTransferEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_blue_disable : Proc(IDCompositionLinearTransferEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_alpha_y_intercept_1 : Proc(IDCompositionLinearTransferEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_alpha_y_intercept_2 : Proc(IDCompositionLinearTransferEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_alpha_slope_1 : Proc(IDCompositionLinearTransferEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_alpha_slope_2 : Proc(IDCompositionLinearTransferEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_alpha_disable : Proc(IDCompositionLinearTransferEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_clamp_output : Proc(IDCompositionLinearTransferEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_red_y_intercept_1, @set_red_y_intercept_2, @set_red_slope_1, @set_red_slope_2, @set_red_disable, @set_green_y_intercept_1, @set_green_y_intercept_2, @set_green_slope_1, @set_green_slope_2, @set_green_disable, @set_blue_y_intercept_1, @set_blue_y_intercept_2, @set_blue_slope_1, @set_blue_slope_2, @set_blue_disable, @set_alpha_y_intercept_1, @set_alpha_y_intercept_2, @set_alpha_slope_1, @set_alpha_slope_2, @set_alpha_disable, @set_clamp_output)
    end
  end

  @[Extern]
  struct IDCompositionLinearTransferEffect
    GUID = LibC::GUID.new(0x4305ee5b_u32, 0xc4a0_u16, 0x4c88_u16, StaticArray[0x93_u8, 0x85_u8, 0x67_u8, 0x12_u8, 0x4e_u8, 0x1_u8, 0x76_u8, 0x83_u8])
    getter lpVtbl : IDCompositionLinearTransferEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionLinearTransferEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionLinearTransferEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionLinearTransferEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionLinearTransferEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_red_y_intercept_1(this : IDCompositionLinearTransferEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_y_intercept_1.call(this, animation)
    end
    def set_red_y_intercept_2(this : IDCompositionLinearTransferEffect*, redYIntercept : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_y_intercept_2.call(this, redYIntercept)
    end
    def set_red_slope_1(this : IDCompositionLinearTransferEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_slope_1.call(this, animation)
    end
    def set_red_slope_2(this : IDCompositionLinearTransferEffect*, redSlope : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_slope_2.call(this, redSlope)
    end
    def set_red_disable(this : IDCompositionLinearTransferEffect*, redDisable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_disable.call(this, redDisable)
    end
    def set_green_y_intercept_1(this : IDCompositionLinearTransferEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_y_intercept_1.call(this, animation)
    end
    def set_green_y_intercept_2(this : IDCompositionLinearTransferEffect*, greenYIntercept : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_y_intercept_2.call(this, greenYIntercept)
    end
    def set_green_slope_1(this : IDCompositionLinearTransferEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_slope_1.call(this, animation)
    end
    def set_green_slope_2(this : IDCompositionLinearTransferEffect*, greenSlope : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_slope_2.call(this, greenSlope)
    end
    def set_green_disable(this : IDCompositionLinearTransferEffect*, greenDisable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_disable.call(this, greenDisable)
    end
    def set_blue_y_intercept_1(this : IDCompositionLinearTransferEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_y_intercept_1.call(this, animation)
    end
    def set_blue_y_intercept_2(this : IDCompositionLinearTransferEffect*, blueYIntercept : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_y_intercept_2.call(this, blueYIntercept)
    end
    def set_blue_slope_1(this : IDCompositionLinearTransferEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_slope_1.call(this, animation)
    end
    def set_blue_slope_2(this : IDCompositionLinearTransferEffect*, blueSlope : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_slope_2.call(this, blueSlope)
    end
    def set_blue_disable(this : IDCompositionLinearTransferEffect*, blueDisable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_disable.call(this, blueDisable)
    end
    def set_alpha_y_intercept_1(this : IDCompositionLinearTransferEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_y_intercept_1.call(this, animation)
    end
    def set_alpha_y_intercept_2(this : IDCompositionLinearTransferEffect*, alphaYIntercept : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_y_intercept_2.call(this, alphaYIntercept)
    end
    def set_alpha_slope_1(this : IDCompositionLinearTransferEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_slope_1.call(this, animation)
    end
    def set_alpha_slope_2(this : IDCompositionLinearTransferEffect*, alphaSlope : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_slope_2.call(this, alphaSlope)
    end
    def set_alpha_disable(this : IDCompositionLinearTransferEffect*, alphaDisable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_disable.call(this, alphaDisable)
    end
    def set_clamp_output(this : IDCompositionLinearTransferEffect*, clampOutput : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clamp_output.call(this, clampOutput)
    end

  end

  @[Extern]
  struct IDCompositionTableTransferEffectVtable
    getter query_interface : Proc(IDCompositionTableTransferEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionTableTransferEffect*, UInt32)
    getter release : Proc(IDCompositionTableTransferEffect*, UInt32)
    getter set_input : Proc(IDCompositionTableTransferEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_red_table : Proc(IDCompositionTableTransferEffect*, Float32*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_green_table : Proc(IDCompositionTableTransferEffect*, Float32*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_blue_table : Proc(IDCompositionTableTransferEffect*, Float32*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_alpha_table : Proc(IDCompositionTableTransferEffect*, Float32*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_red_disable : Proc(IDCompositionTableTransferEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_green_disable : Proc(IDCompositionTableTransferEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_blue_disable : Proc(IDCompositionTableTransferEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_alpha_disable : Proc(IDCompositionTableTransferEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_clamp_output : Proc(IDCompositionTableTransferEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_red_table_value_1 : Proc(IDCompositionTableTransferEffect*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter set_red_table_value_2 : Proc(IDCompositionTableTransferEffect*, UInt32, Float32, Win32cr::Foundation::HRESULT)
    getter set_green_table_value_1 : Proc(IDCompositionTableTransferEffect*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter set_green_table_value_2 : Proc(IDCompositionTableTransferEffect*, UInt32, Float32, Win32cr::Foundation::HRESULT)
    getter set_blue_table_value_1 : Proc(IDCompositionTableTransferEffect*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter set_blue_table_value_2 : Proc(IDCompositionTableTransferEffect*, UInt32, Float32, Win32cr::Foundation::HRESULT)
    getter set_alpha_table_value_1 : Proc(IDCompositionTableTransferEffect*, UInt32, Void*, Win32cr::Foundation::HRESULT)
    getter set_alpha_table_value_2 : Proc(IDCompositionTableTransferEffect*, UInt32, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_red_table, @set_green_table, @set_blue_table, @set_alpha_table, @set_red_disable, @set_green_disable, @set_blue_disable, @set_alpha_disable, @set_clamp_output, @set_red_table_value_1, @set_red_table_value_2, @set_green_table_value_1, @set_green_table_value_2, @set_blue_table_value_1, @set_blue_table_value_2, @set_alpha_table_value_1, @set_alpha_table_value_2)
    end
  end

  @[Extern]
  struct IDCompositionTableTransferEffect
    GUID = LibC::GUID.new(0x9b7e82e2_u32, 0x69c5_u16, 0x4eb4_u16, StaticArray[0xa5_u8, 0xf5_u8, 0xa7_u8, 0x3_u8, 0x3f_u8, 0x51_u8, 0x32_u8, 0xcd_u8])
    getter lpVtbl : IDCompositionTableTransferEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionTableTransferEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionTableTransferEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionTableTransferEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionTableTransferEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_red_table(this : IDCompositionTableTransferEffect*, tableValues : Float32*, count : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_table.call(this, tableValues, count)
    end
    def set_green_table(this : IDCompositionTableTransferEffect*, tableValues : Float32*, count : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_table.call(this, tableValues, count)
    end
    def set_blue_table(this : IDCompositionTableTransferEffect*, tableValues : Float32*, count : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_table.call(this, tableValues, count)
    end
    def set_alpha_table(this : IDCompositionTableTransferEffect*, tableValues : Float32*, count : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_table.call(this, tableValues, count)
    end
    def set_red_disable(this : IDCompositionTableTransferEffect*, redDisable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_disable.call(this, redDisable)
    end
    def set_green_disable(this : IDCompositionTableTransferEffect*, greenDisable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_disable.call(this, greenDisable)
    end
    def set_blue_disable(this : IDCompositionTableTransferEffect*, blueDisable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_disable.call(this, blueDisable)
    end
    def set_alpha_disable(this : IDCompositionTableTransferEffect*, alphaDisable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_disable.call(this, alphaDisable)
    end
    def set_clamp_output(this : IDCompositionTableTransferEffect*, clampOutput : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clamp_output.call(this, clampOutput)
    end
    def set_red_table_value_1(this : IDCompositionTableTransferEffect*, index : UInt32, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_table_value_1.call(this, index, animation)
    end
    def set_red_table_value_2(this : IDCompositionTableTransferEffect*, index : UInt32, value : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_red_table_value_2.call(this, index, value)
    end
    def set_green_table_value_1(this : IDCompositionTableTransferEffect*, index : UInt32, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_table_value_1.call(this, index, animation)
    end
    def set_green_table_value_2(this : IDCompositionTableTransferEffect*, index : UInt32, value : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_green_table_value_2.call(this, index, value)
    end
    def set_blue_table_value_1(this : IDCompositionTableTransferEffect*, index : UInt32, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_table_value_1.call(this, index, animation)
    end
    def set_blue_table_value_2(this : IDCompositionTableTransferEffect*, index : UInt32, value : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_blue_table_value_2.call(this, index, value)
    end
    def set_alpha_table_value_1(this : IDCompositionTableTransferEffect*, index : UInt32, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_table_value_1.call(this, index, animation)
    end
    def set_alpha_table_value_2(this : IDCompositionTableTransferEffect*, index : UInt32, value : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_table_value_2.call(this, index, value)
    end

  end

  @[Extern]
  struct IDCompositionCompositeEffectVtable
    getter query_interface : Proc(IDCompositionCompositeEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionCompositeEffect*, UInt32)
    getter release : Proc(IDCompositionCompositeEffect*, UInt32)
    getter set_input : Proc(IDCompositionCompositeEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_mode : Proc(IDCompositionCompositeEffect*, Win32cr::Graphics::Direct2D::Common::D2D1_COMPOSITE_MODE, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_mode)
    end
  end

  @[Extern]
  struct IDCompositionCompositeEffect
    GUID = LibC::GUID.new(0x576616c0_u32, 0xa231_u16, 0x494d_u16, StaticArray[0xa3_u8, 0x8d_u8, 0x0_u8, 0xfd_u8, 0x5e_u8, 0xc4_u8, 0xdb_u8, 0x46_u8])
    getter lpVtbl : IDCompositionCompositeEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionCompositeEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionCompositeEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionCompositeEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionCompositeEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_mode(this : IDCompositionCompositeEffect*, mode : Win32cr::Graphics::Direct2D::Common::D2D1_COMPOSITE_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_mode.call(this, mode)
    end

  end

  @[Extern]
  struct IDCompositionBlendEffectVtable
    getter query_interface : Proc(IDCompositionBlendEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionBlendEffect*, UInt32)
    getter release : Proc(IDCompositionBlendEffect*, UInt32)
    getter set_input : Proc(IDCompositionBlendEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_mode : Proc(IDCompositionBlendEffect*, Win32cr::Graphics::Direct2D::Common::D2D1_BLEND_MODE, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_mode)
    end
  end

  @[Extern]
  struct IDCompositionBlendEffect
    GUID = LibC::GUID.new(0x33ecdc0a_u32, 0x578a_u16, 0x4a11_u16, StaticArray[0x9c_u8, 0x14_u8, 0xc_u8, 0xb9_u8, 0x5_u8, 0x17_u8, 0xf9_u8, 0xc5_u8])
    getter lpVtbl : IDCompositionBlendEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionBlendEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionBlendEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionBlendEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionBlendEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_mode(this : IDCompositionBlendEffect*, mode : Win32cr::Graphics::Direct2D::Common::D2D1_BLEND_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_mode.call(this, mode)
    end

  end

  @[Extern]
  struct IDCompositionArithmeticCompositeEffectVtable
    getter query_interface : Proc(IDCompositionArithmeticCompositeEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionArithmeticCompositeEffect*, UInt32)
    getter release : Proc(IDCompositionArithmeticCompositeEffect*, UInt32)
    getter set_input : Proc(IDCompositionArithmeticCompositeEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_coefficients : Proc(IDCompositionArithmeticCompositeEffect*, Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_4F*, Win32cr::Foundation::HRESULT)
    getter set_clamp_output : Proc(IDCompositionArithmeticCompositeEffect*, Win32cr::Foundation::BOOL, Win32cr::Foundation::HRESULT)
    getter set_coefficient1_1 : Proc(IDCompositionArithmeticCompositeEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_coefficient1_2 : Proc(IDCompositionArithmeticCompositeEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_coefficient2_1 : Proc(IDCompositionArithmeticCompositeEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_coefficient2_2 : Proc(IDCompositionArithmeticCompositeEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_coefficient3_1 : Proc(IDCompositionArithmeticCompositeEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_coefficient3_2 : Proc(IDCompositionArithmeticCompositeEffect*, Float32, Win32cr::Foundation::HRESULT)
    getter set_coefficient4_1 : Proc(IDCompositionArithmeticCompositeEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_coefficient4_2 : Proc(IDCompositionArithmeticCompositeEffect*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_coefficients, @set_clamp_output, @set_coefficient1_1, @set_coefficient1_2, @set_coefficient2_1, @set_coefficient2_2, @set_coefficient3_1, @set_coefficient3_2, @set_coefficient4_1, @set_coefficient4_2)
    end
  end

  @[Extern]
  struct IDCompositionArithmeticCompositeEffect
    GUID = LibC::GUID.new(0x3b67dfa8_u32, 0xe3dd_u16, 0x4e61_u16, StaticArray[0xb6_u8, 0x40_u8, 0x46_u8, 0xc2_u8, 0xf3_u8, 0xd7_u8, 0x39_u8, 0xdc_u8])
    getter lpVtbl : IDCompositionArithmeticCompositeEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionArithmeticCompositeEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionArithmeticCompositeEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionArithmeticCompositeEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionArithmeticCompositeEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_coefficients(this : IDCompositionArithmeticCompositeEffect*, coefficients : Win32cr::Graphics::Direct2D::Common::D2D_VECTOR_4F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_coefficients.call(this, coefficients)
    end
    def set_clamp_output(this : IDCompositionArithmeticCompositeEffect*, clampoutput : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_clamp_output.call(this, clampoutput)
    end
    def set_coefficient1_1(this : IDCompositionArithmeticCompositeEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_coefficient1_1.call(this, animation)
    end
    def set_coefficient1_2(this : IDCompositionArithmeticCompositeEffect*, coeffcient1 : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_coefficient1_2.call(this, coeffcient1)
    end
    def set_coefficient2_1(this : IDCompositionArithmeticCompositeEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_coefficient2_1.call(this, animation)
    end
    def set_coefficient2_2(this : IDCompositionArithmeticCompositeEffect*, coefficient2 : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_coefficient2_2.call(this, coefficient2)
    end
    def set_coefficient3_1(this : IDCompositionArithmeticCompositeEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_coefficient3_1.call(this, animation)
    end
    def set_coefficient3_2(this : IDCompositionArithmeticCompositeEffect*, coefficient3 : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_coefficient3_2.call(this, coefficient3)
    end
    def set_coefficient4_1(this : IDCompositionArithmeticCompositeEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_coefficient4_1.call(this, animation)
    end
    def set_coefficient4_2(this : IDCompositionArithmeticCompositeEffect*, coefficient4 : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_coefficient4_2.call(this, coefficient4)
    end

  end

  @[Extern]
  struct IDCompositionAffineTransform2DEffectVtable
    getter query_interface : Proc(IDCompositionAffineTransform2DEffect*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionAffineTransform2DEffect*, UInt32)
    getter release : Proc(IDCompositionAffineTransform2DEffect*, UInt32)
    getter set_input : Proc(IDCompositionAffineTransform2DEffect*, UInt32, Void*, UInt32, Win32cr::Foundation::HRESULT)
    getter set_interpolation_mode : Proc(IDCompositionAffineTransform2DEffect*, Win32cr::Graphics::Direct2D::Common::D2D1_2DAFFINETRANSFORM_INTERPOLATION_MODE, Win32cr::Foundation::HRESULT)
    getter set_border_mode : Proc(IDCompositionAffineTransform2DEffect*, Win32cr::Graphics::Direct2D::Common::D2D1_BORDER_MODE, Win32cr::Foundation::HRESULT)
    getter set_transform_matrix : Proc(IDCompositionAffineTransform2DEffect*, Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*, Win32cr::Foundation::HRESULT)
    getter set_transform_matrix_element_1 : Proc(IDCompositionAffineTransform2DEffect*, Int32, Int32, Void*, Win32cr::Foundation::HRESULT)
    getter set_transform_matrix_element_2 : Proc(IDCompositionAffineTransform2DEffect*, Int32, Int32, Float32, Win32cr::Foundation::HRESULT)
    getter set_sharpness_1 : Proc(IDCompositionAffineTransform2DEffect*, Void*, Win32cr::Foundation::HRESULT)
    getter set_sharpness_2 : Proc(IDCompositionAffineTransform2DEffect*, Float32, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_input, @set_interpolation_mode, @set_border_mode, @set_transform_matrix, @set_transform_matrix_element_1, @set_transform_matrix_element_2, @set_sharpness_1, @set_sharpness_2)
    end
  end

  @[Extern]
  struct IDCompositionAffineTransform2DEffect
    GUID = LibC::GUID.new(0xb74b9e8_u32, 0xcdd6_u16, 0x492f_u16, StaticArray[0xbb_u8, 0xbc_u8, 0x5e_u8, 0xd3_u8, 0x21_u8, 0x57_u8, 0x2_u8, 0x6d_u8])
    getter lpVtbl : IDCompositionAffineTransform2DEffectVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionAffineTransform2DEffect*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionAffineTransform2DEffect*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionAffineTransform2DEffect*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_input(this : IDCompositionAffineTransform2DEffect*, index : UInt32, input : Void*, flags : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_input.call(this, index, input, flags)
    end
    def set_interpolation_mode(this : IDCompositionAffineTransform2DEffect*, interpolationMode : Win32cr::Graphics::Direct2D::Common::D2D1_2DAFFINETRANSFORM_INTERPOLATION_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_interpolation_mode.call(this, interpolationMode)
    end
    def set_border_mode(this : IDCompositionAffineTransform2DEffect*, borderMode : Win32cr::Graphics::Direct2D::Common::D2D1_BORDER_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_border_mode.call(this, borderMode)
    end
    def set_transform_matrix(this : IDCompositionAffineTransform2DEffect*, transformMatrix : Win32cr::Graphics::Direct2D::Common::D2D_MATRIX_3X2_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_matrix.call(this, transformMatrix)
    end
    def set_transform_matrix_element_1(this : IDCompositionAffineTransform2DEffect*, row : Int32, column : Int32, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_matrix_element_1.call(this, row, column, animation)
    end
    def set_transform_matrix_element_2(this : IDCompositionAffineTransform2DEffect*, row : Int32, column : Int32, value : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_transform_matrix_element_2.call(this, row, column, value)
    end
    def set_sharpness_1(this : IDCompositionAffineTransform2DEffect*, animation : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_sharpness_1.call(this, animation)
    end
    def set_sharpness_2(this : IDCompositionAffineTransform2DEffect*, sharpness : Float32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_sharpness_2.call(this, sharpness)
    end

  end

  @[Extern]
  struct IDCompositionDelegatedInkTrailVtable
    getter query_interface : Proc(IDCompositionDelegatedInkTrail*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionDelegatedInkTrail*, UInt32)
    getter release : Proc(IDCompositionDelegatedInkTrail*, UInt32)
    getter add_trail_points : Proc(IDCompositionDelegatedInkTrail*, Win32cr::Graphics::DirectComposition::DCompositionInkTrailPoint*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter add_trail_points_with_prediction : Proc(IDCompositionDelegatedInkTrail*, Win32cr::Graphics::DirectComposition::DCompositionInkTrailPoint*, UInt32, Win32cr::Graphics::DirectComposition::DCompositionInkTrailPoint*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter remove_trail_points : Proc(IDCompositionDelegatedInkTrail*, UInt32, Win32cr::Foundation::HRESULT)
    getter start_new_trail : Proc(IDCompositionDelegatedInkTrail*, Win32cr::Graphics::Direct2D::Common::D2D1_COLOR_F*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @add_trail_points, @add_trail_points_with_prediction, @remove_trail_points, @start_new_trail)
    end
  end

  @[Extern]
  struct IDCompositionDelegatedInkTrail
    GUID = LibC::GUID.new(0xc2448e9b_u32, 0x547d_u16, 0x4057_u16, StaticArray[0x8c_u8, 0xf5_u8, 0x81_u8, 0x44_u8, 0xed_u8, 0xe1_u8, 0xc2_u8, 0xda_u8])
    getter lpVtbl : IDCompositionDelegatedInkTrailVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionDelegatedInkTrail*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionDelegatedInkTrail*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionDelegatedInkTrail*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def add_trail_points(this : IDCompositionDelegatedInkTrail*, inkPoints : Win32cr::Graphics::DirectComposition::DCompositionInkTrailPoint*, inkPointsCount : UInt32, generationId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_trail_points.call(this, inkPoints, inkPointsCount, generationId)
    end
    def add_trail_points_with_prediction(this : IDCompositionDelegatedInkTrail*, inkPoints : Win32cr::Graphics::DirectComposition::DCompositionInkTrailPoint*, inkPointsCount : UInt32, predictedInkPoints : Win32cr::Graphics::DirectComposition::DCompositionInkTrailPoint*, predictedInkPointsCount : UInt32, generationId : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.add_trail_points_with_prediction.call(this, inkPoints, inkPointsCount, predictedInkPoints, predictedInkPointsCount, generationId)
    end
    def remove_trail_points(this : IDCompositionDelegatedInkTrail*, generationId : UInt32) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.remove_trail_points.call(this, generationId)
    end
    def start_new_trail(this : IDCompositionDelegatedInkTrail*, color : Win32cr::Graphics::Direct2D::Common::D2D1_COLOR_F*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.start_new_trail.call(this, color)
    end

  end

  @[Extern]
  struct IDCompositionInkTrailDeviceVtable
    getter query_interface : Proc(IDCompositionInkTrailDevice*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionInkTrailDevice*, UInt32)
    getter release : Proc(IDCompositionInkTrailDevice*, UInt32)
    getter create_delegated_ink_trail : Proc(IDCompositionInkTrailDevice*, Void**, Win32cr::Foundation::HRESULT)
    getter create_delegated_ink_trail_for_swap_chain : Proc(IDCompositionInkTrailDevice*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_delegated_ink_trail, @create_delegated_ink_trail_for_swap_chain)
    end
  end

  @[Extern]
  struct IDCompositionInkTrailDevice
    GUID = LibC::GUID.new(0xdf0c7cec_u32, 0xcdeb_u16, 0x4d4a_u16, StaticArray[0xb9_u8, 0x1c_u8, 0x72_u8, 0x1b_u8, 0xf2_u8, 0x2f_u8, 0x4e_u8, 0x6c_u8])
    getter lpVtbl : IDCompositionInkTrailDeviceVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionInkTrailDevice*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionInkTrailDevice*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionInkTrailDevice*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_delegated_ink_trail(this : IDCompositionInkTrailDevice*, inkTrail : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_delegated_ink_trail.call(this, inkTrail)
    end
    def create_delegated_ink_trail_for_swap_chain(this : IDCompositionInkTrailDevice*, swapChain : Void*, inkTrail : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_delegated_ink_trail_for_swap_chain.call(this, swapChain, inkTrail)
    end

  end

  @[Extern]
  struct IDCompositionTextureVtable
    getter query_interface : Proc(IDCompositionTexture*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionTexture*, UInt32)
    getter release : Proc(IDCompositionTexture*, UInt32)
    getter set_source_rect : Proc(IDCompositionTexture*, Win32cr::Graphics::Direct2D::Common::D2D_RECT_U*, Win32cr::Foundation::HRESULT)
    getter set_color_space : Proc(IDCompositionTexture*, Win32cr::Graphics::Dxgi::Common::DXGI_COLOR_SPACE_TYPE, Win32cr::Foundation::HRESULT)
    getter set_alpha_mode : Proc(IDCompositionTexture*, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Win32cr::Foundation::HRESULT)
    getter get_available_fence : Proc(IDCompositionTexture*, UInt64*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_source_rect, @set_color_space, @set_alpha_mode, @get_available_fence)
    end
  end

  @[Extern]
  struct IDCompositionTexture
    GUID = LibC::GUID.new(0x929bb1aa_u32, 0x725f_u16, 0x433b_u16, StaticArray[0xab_u8, 0xd7_u8, 0x27_u8, 0x30_u8, 0x75_u8, 0xa8_u8, 0x35_u8, 0xf2_u8])
    getter lpVtbl : IDCompositionTextureVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionTexture*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionTexture*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionTexture*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_source_rect(this : IDCompositionTexture*, sourceRect : Win32cr::Graphics::Direct2D::Common::D2D_RECT_U*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_source_rect.call(this, sourceRect)
    end
    def set_color_space(this : IDCompositionTexture*, colorSpace : Win32cr::Graphics::Dxgi::Common::DXGI_COLOR_SPACE_TYPE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_color_space.call(this, colorSpace)
    end
    def set_alpha_mode(this : IDCompositionTexture*, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_alpha_mode.call(this, alphaMode)
    end
    def get_available_fence(this : IDCompositionTexture*, fenceValue : UInt64*, iid : LibC::GUID*, availableFence : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_available_fence.call(this, fenceValue, iid, availableFence)
    end

  end

  @[Extern]
  struct IDCompositionDevice4Vtable
    getter query_interface : Proc(IDCompositionDevice4*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionDevice4*, UInt32)
    getter release : Proc(IDCompositionDevice4*, UInt32)
    getter commit : Proc(IDCompositionDevice4*, Win32cr::Foundation::HRESULT)
    getter wait_for_commit_completion : Proc(IDCompositionDevice4*, Win32cr::Foundation::HRESULT)
    getter get_frame_statistics : Proc(IDCompositionDevice4*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*, Win32cr::Foundation::HRESULT)
    getter create_visual : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface_factory : Proc(IDCompositionDevice4*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface : Proc(IDCompositionDevice4*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_virtual_surface : Proc(IDCompositionDevice4*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_skew_transform : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform_group : Proc(IDCompositionDevice4*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform3_d : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform3_d : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform3_d : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform3_d : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform3_d_group : Proc(IDCompositionDevice4*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_effect_group : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rectangle_clip : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_animation : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_gaussian_blur_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_brightness_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_color_matrix_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_shadow_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_hue_rotation_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_saturation_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_turbulence_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_linear_transfer_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_table_transfer_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_composite_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_blend_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_arithmetic_composite_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter create_affine_transform2_d_effect : Proc(IDCompositionDevice4*, Void**, Win32cr::Foundation::HRESULT)
    getter check_composition_texture_support : Proc(IDCompositionDevice4*, Void*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter create_composition_texture : Proc(IDCompositionDevice4*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @commit, @wait_for_commit_completion, @get_frame_statistics, @create_visual, @create_surface_factory, @create_surface, @create_virtual_surface, @create_translate_transform, @create_scale_transform, @create_rotate_transform, @create_skew_transform, @create_matrix_transform, @create_transform_group, @create_translate_transform3_d, @create_scale_transform3_d, @create_rotate_transform3_d, @create_matrix_transform3_d, @create_transform3_d_group, @create_effect_group, @create_rectangle_clip, @create_animation, @create_gaussian_blur_effect, @create_brightness_effect, @create_color_matrix_effect, @create_shadow_effect, @create_hue_rotation_effect, @create_saturation_effect, @create_turbulence_effect, @create_linear_transfer_effect, @create_table_transfer_effect, @create_composite_effect, @create_blend_effect, @create_arithmetic_composite_effect, @create_affine_transform2_d_effect, @check_composition_texture_support, @create_composition_texture)
    end
  end

  @[Extern]
  struct IDCompositionDevice4
    GUID = LibC::GUID.new(0x85fc5cca_u32, 0x2da6_u16, 0x494c_u16, StaticArray[0x86_u8, 0xb6_u8, 0x4a_u8, 0x77_u8, 0x5c_u8, 0x4_u8, 0x9b_u8, 0x8a_u8])
    getter lpVtbl : IDCompositionDevice4Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionDevice4*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionDevice4*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionDevice4*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def commit(this : IDCompositionDevice4*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this)
    end
    def wait_for_commit_completion(this : IDCompositionDevice4*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_commit_completion.call(this)
    end
    def get_frame_statistics(this : IDCompositionDevice4*, statistics : Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_frame_statistics.call(this, statistics)
    end
    def create_visual(this : IDCompositionDevice4*, visual : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_visual.call(this, visual)
    end
    def create_surface_factory(this : IDCompositionDevice4*, renderingDevice : Void*, surfaceFactory : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface_factory.call(this, renderingDevice, surfaceFactory)
    end
    def create_surface(this : IDCompositionDevice4*, width : UInt32, height : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface.call(this, width, height, pixelFormat, alphaMode, surface)
    end
    def create_virtual_surface(this : IDCompositionDevice4*, initialWidth : UInt32, initialHeight : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, virtualSurface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_surface.call(this, initialWidth, initialHeight, pixelFormat, alphaMode, virtualSurface)
    end
    def create_translate_transform(this : IDCompositionDevice4*, translateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform.call(this, translateTransform)
    end
    def create_scale_transform(this : IDCompositionDevice4*, scaleTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform.call(this, scaleTransform)
    end
    def create_rotate_transform(this : IDCompositionDevice4*, rotateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform.call(this, rotateTransform)
    end
    def create_skew_transform(this : IDCompositionDevice4*, skewTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_skew_transform.call(this, skewTransform)
    end
    def create_matrix_transform(this : IDCompositionDevice4*, matrixTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform.call(this, matrixTransform)
    end
    def create_transform_group(this : IDCompositionDevice4*, transforms : Void**, elements : UInt32, transformGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform_group.call(this, transforms, elements, transformGroup)
    end
    def create_translate_transform3_d(this : IDCompositionDevice4*, translateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform3_d.call(this, translateTransform3D)
    end
    def create_scale_transform3_d(this : IDCompositionDevice4*, scaleTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform3_d.call(this, scaleTransform3D)
    end
    def create_rotate_transform3_d(this : IDCompositionDevice4*, rotateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform3_d.call(this, rotateTransform3D)
    end
    def create_matrix_transform3_d(this : IDCompositionDevice4*, matrixTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform3_d.call(this, matrixTransform3D)
    end
    def create_transform3_d_group(this : IDCompositionDevice4*, transforms3D : Void**, elements : UInt32, transform3DGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform3_d_group.call(this, transforms3D, elements, transform3DGroup)
    end
    def create_effect_group(this : IDCompositionDevice4*, effectGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_effect_group.call(this, effectGroup)
    end
    def create_rectangle_clip(this : IDCompositionDevice4*, clip : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rectangle_clip.call(this, clip)
    end
    def create_animation(this : IDCompositionDevice4*, animation : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_animation.call(this, animation)
    end
    def create_gaussian_blur_effect(this : IDCompositionDevice4*, gaussianBlurEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_gaussian_blur_effect.call(this, gaussianBlurEffect)
    end
    def create_brightness_effect(this : IDCompositionDevice4*, brightnessEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_brightness_effect.call(this, brightnessEffect)
    end
    def create_color_matrix_effect(this : IDCompositionDevice4*, colorMatrixEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_color_matrix_effect.call(this, colorMatrixEffect)
    end
    def create_shadow_effect(this : IDCompositionDevice4*, shadowEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_shadow_effect.call(this, shadowEffect)
    end
    def create_hue_rotation_effect(this : IDCompositionDevice4*, hueRotationEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_hue_rotation_effect.call(this, hueRotationEffect)
    end
    def create_saturation_effect(this : IDCompositionDevice4*, saturationEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_saturation_effect.call(this, saturationEffect)
    end
    def create_turbulence_effect(this : IDCompositionDevice4*, turbulenceEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_turbulence_effect.call(this, turbulenceEffect)
    end
    def create_linear_transfer_effect(this : IDCompositionDevice4*, linearTransferEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_linear_transfer_effect.call(this, linearTransferEffect)
    end
    def create_table_transfer_effect(this : IDCompositionDevice4*, tableTransferEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_table_transfer_effect.call(this, tableTransferEffect)
    end
    def create_composite_effect(this : IDCompositionDevice4*, compositeEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_composite_effect.call(this, compositeEffect)
    end
    def create_blend_effect(this : IDCompositionDevice4*, blendEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_blend_effect.call(this, blendEffect)
    end
    def create_arithmetic_composite_effect(this : IDCompositionDevice4*, arithmeticCompositeEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_arithmetic_composite_effect.call(this, arithmeticCompositeEffect)
    end
    def create_affine_transform2_d_effect(this : IDCompositionDevice4*, affineTransform2dEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_affine_transform2_d_effect.call(this, affineTransform2dEffect)
    end
    def check_composition_texture_support(this : IDCompositionDevice4*, renderingDevice : Void*, supportsCompositionTextures : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.check_composition_texture_support.call(this, renderingDevice, supportsCompositionTextures)
    end
    def create_composition_texture(this : IDCompositionDevice4*, d3dTexture : Void*, compositionTexture : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_composition_texture.call(this, d3dTexture, compositionTexture)
    end

  end

  @[Extern]
  struct IDCompositionDynamicTextureVtable
    getter query_interface : Proc(IDCompositionDynamicTexture*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionDynamicTexture*, UInt32)
    getter release : Proc(IDCompositionDynamicTexture*, UInt32)
    getter set_texture_1 : Proc(IDCompositionDynamicTexture*, Void*, Win32cr::Foundation::RECT*, LibC::UIntPtrT, Win32cr::Foundation::HRESULT)
    getter set_texture_2 : Proc(IDCompositionDynamicTexture*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @set_texture_1, @set_texture_2)
    end
  end

  @[Extern]
  struct IDCompositionDynamicTexture
    GUID = LibC::GUID.new(0xa1de1d3f_u32, 0x6405_u16, 0x447f_u16, StaticArray[0x8e_u8, 0x95_u8, 0x13_u8, 0x83_u8, 0xa3_u8, 0x4b_u8, 0x2_u8, 0x77_u8])
    getter lpVtbl : IDCompositionDynamicTextureVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionDynamicTexture*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionDynamicTexture*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionDynamicTexture*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def set_texture_1(this : IDCompositionDynamicTexture*, pTexture : Void*, pRects : Win32cr::Foundation::RECT*, rectCount : LibC::UIntPtrT) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_texture_1.call(this, pTexture, pRects, rectCount)
    end
    def set_texture_2(this : IDCompositionDynamicTexture*, pTexture : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_texture_2.call(this, pTexture)
    end

  end

  @[Extern]
  struct IDCompositionDevice5Vtable
    getter query_interface : Proc(IDCompositionDevice5*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IDCompositionDevice5*, UInt32)
    getter release : Proc(IDCompositionDevice5*, UInt32)
    getter commit : Proc(IDCompositionDevice5*, Win32cr::Foundation::HRESULT)
    getter wait_for_commit_completion : Proc(IDCompositionDevice5*, Win32cr::Foundation::HRESULT)
    getter get_frame_statistics : Proc(IDCompositionDevice5*, Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*, Win32cr::Foundation::HRESULT)
    getter create_visual : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface_factory : Proc(IDCompositionDevice5*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_surface : Proc(IDCompositionDevice5*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_virtual_surface : Proc(IDCompositionDevice5*, UInt32, UInt32, Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_skew_transform : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform_group : Proc(IDCompositionDevice5*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_translate_transform3_d : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_scale_transform3_d : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rotate_transform3_d : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_matrix_transform3_d : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_transform3_d_group : Proc(IDCompositionDevice5*, Void**, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter create_effect_group : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_rectangle_clip : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_animation : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_gaussian_blur_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_brightness_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_color_matrix_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_shadow_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_hue_rotation_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_saturation_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_turbulence_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_linear_transfer_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_table_transfer_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_composite_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_blend_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_arithmetic_composite_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter create_affine_transform2_d_effect : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    getter check_composition_texture_support : Proc(IDCompositionDevice5*, Void*, Win32cr::Foundation::BOOL*, Win32cr::Foundation::HRESULT)
    getter create_composition_texture : Proc(IDCompositionDevice5*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter create_dynamic_texture : Proc(IDCompositionDevice5*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @commit, @wait_for_commit_completion, @get_frame_statistics, @create_visual, @create_surface_factory, @create_surface, @create_virtual_surface, @create_translate_transform, @create_scale_transform, @create_rotate_transform, @create_skew_transform, @create_matrix_transform, @create_transform_group, @create_translate_transform3_d, @create_scale_transform3_d, @create_rotate_transform3_d, @create_matrix_transform3_d, @create_transform3_d_group, @create_effect_group, @create_rectangle_clip, @create_animation, @create_gaussian_blur_effect, @create_brightness_effect, @create_color_matrix_effect, @create_shadow_effect, @create_hue_rotation_effect, @create_saturation_effect, @create_turbulence_effect, @create_linear_transfer_effect, @create_table_transfer_effect, @create_composite_effect, @create_blend_effect, @create_arithmetic_composite_effect, @create_affine_transform2_d_effect, @check_composition_texture_support, @create_composition_texture, @create_dynamic_texture)
    end
  end

  @[Extern]
  struct IDCompositionDevice5
    GUID = LibC::GUID.new(0x2c6bebfe_u32, 0xa603_u16, 0x472f_u16, StaticArray[0xaf_u8, 0x34_u8, 0xd2_u8, 0x44_u8, 0x33_u8, 0x56_u8, 0xe6_u8, 0x1b_u8])
    getter lpVtbl : IDCompositionDevice5Vtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IDCompositionDevice5*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IDCompositionDevice5*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IDCompositionDevice5*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def commit(this : IDCompositionDevice5*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.commit.call(this)
    end
    def wait_for_commit_completion(this : IDCompositionDevice5*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.wait_for_commit_completion.call(this)
    end
    def get_frame_statistics(this : IDCompositionDevice5*, statistics : Win32cr::Graphics::DirectComposition::DCOMPOSITION_FRAME_STATISTICS*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_frame_statistics.call(this, statistics)
    end
    def create_visual(this : IDCompositionDevice5*, visual : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_visual.call(this, visual)
    end
    def create_surface_factory(this : IDCompositionDevice5*, renderingDevice : Void*, surfaceFactory : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface_factory.call(this, renderingDevice, surfaceFactory)
    end
    def create_surface(this : IDCompositionDevice5*, width : UInt32, height : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, surface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_surface.call(this, width, height, pixelFormat, alphaMode, surface)
    end
    def create_virtual_surface(this : IDCompositionDevice5*, initialWidth : UInt32, initialHeight : UInt32, pixelFormat : Win32cr::Graphics::Dxgi::Common::DXGI_FORMAT, alphaMode : Win32cr::Graphics::Dxgi::Common::DXGI_ALPHA_MODE, virtualSurface : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_virtual_surface.call(this, initialWidth, initialHeight, pixelFormat, alphaMode, virtualSurface)
    end
    def create_translate_transform(this : IDCompositionDevice5*, translateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform.call(this, translateTransform)
    end
    def create_scale_transform(this : IDCompositionDevice5*, scaleTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform.call(this, scaleTransform)
    end
    def create_rotate_transform(this : IDCompositionDevice5*, rotateTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform.call(this, rotateTransform)
    end
    def create_skew_transform(this : IDCompositionDevice5*, skewTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_skew_transform.call(this, skewTransform)
    end
    def create_matrix_transform(this : IDCompositionDevice5*, matrixTransform : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform.call(this, matrixTransform)
    end
    def create_transform_group(this : IDCompositionDevice5*, transforms : Void**, elements : UInt32, transformGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform_group.call(this, transforms, elements, transformGroup)
    end
    def create_translate_transform3_d(this : IDCompositionDevice5*, translateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_translate_transform3_d.call(this, translateTransform3D)
    end
    def create_scale_transform3_d(this : IDCompositionDevice5*, scaleTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_scale_transform3_d.call(this, scaleTransform3D)
    end
    def create_rotate_transform3_d(this : IDCompositionDevice5*, rotateTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rotate_transform3_d.call(this, rotateTransform3D)
    end
    def create_matrix_transform3_d(this : IDCompositionDevice5*, matrixTransform3D : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_matrix_transform3_d.call(this, matrixTransform3D)
    end
    def create_transform3_d_group(this : IDCompositionDevice5*, transforms3D : Void**, elements : UInt32, transform3DGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_transform3_d_group.call(this, transforms3D, elements, transform3DGroup)
    end
    def create_effect_group(this : IDCompositionDevice5*, effectGroup : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_effect_group.call(this, effectGroup)
    end
    def create_rectangle_clip(this : IDCompositionDevice5*, clip : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_rectangle_clip.call(this, clip)
    end
    def create_animation(this : IDCompositionDevice5*, animation : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_animation.call(this, animation)
    end
    def create_gaussian_blur_effect(this : IDCompositionDevice5*, gaussianBlurEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_gaussian_blur_effect.call(this, gaussianBlurEffect)
    end
    def create_brightness_effect(this : IDCompositionDevice5*, brightnessEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_brightness_effect.call(this, brightnessEffect)
    end
    def create_color_matrix_effect(this : IDCompositionDevice5*, colorMatrixEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_color_matrix_effect.call(this, colorMatrixEffect)
    end
    def create_shadow_effect(this : IDCompositionDevice5*, shadowEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_shadow_effect.call(this, shadowEffect)
    end
    def create_hue_rotation_effect(this : IDCompositionDevice5*, hueRotationEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_hue_rotation_effect.call(this, hueRotationEffect)
    end
    def create_saturation_effect(this : IDCompositionDevice5*, saturationEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_saturation_effect.call(this, saturationEffect)
    end
    def create_turbulence_effect(this : IDCompositionDevice5*, turbulenceEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_turbulence_effect.call(this, turbulenceEffect)
    end
    def create_linear_transfer_effect(this : IDCompositionDevice5*, linearTransferEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_linear_transfer_effect.call(this, linearTransferEffect)
    end
    def create_table_transfer_effect(this : IDCompositionDevice5*, tableTransferEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_table_transfer_effect.call(this, tableTransferEffect)
    end
    def create_composite_effect(this : IDCompositionDevice5*, compositeEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_composite_effect.call(this, compositeEffect)
    end
    def create_blend_effect(this : IDCompositionDevice5*, blendEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_blend_effect.call(this, blendEffect)
    end
    def create_arithmetic_composite_effect(this : IDCompositionDevice5*, arithmeticCompositeEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_arithmetic_composite_effect.call(this, arithmeticCompositeEffect)
    end
    def create_affine_transform2_d_effect(this : IDCompositionDevice5*, affineTransform2dEffect : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_affine_transform2_d_effect.call(this, affineTransform2dEffect)
    end
    def check_composition_texture_support(this : IDCompositionDevice5*, renderingDevice : Void*, supportsCompositionTextures : Win32cr::Foundation::BOOL*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.check_composition_texture_support.call(this, renderingDevice, supportsCompositionTextures)
    end
    def create_composition_texture(this : IDCompositionDevice5*, d3dTexture : Void*, compositionTexture : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_composition_texture.call(this, d3dTexture, compositionTexture)
    end
    def create_dynamic_texture(this : IDCompositionDevice5*, compositionDynamicTexture : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_dynamic_texture.call(this, compositionDynamicTexture)
    end

  end

  def dCompositionCreateDevice(dxgiDevice : Void*, iid : LibC::GUID*, dcompositionDevice : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionCreateDevice(dxgiDevice, iid, dcompositionDevice), "dcomp.dll"
    {% end %}
  end

  def dCompositionCreateDevice2(renderingDevice : Void*, iid : LibC::GUID*, dcompositionDevice : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionCreateDevice2(renderingDevice, iid, dcompositionDevice), "dcomp.dll"
    {% end %}
  end

  def dCompositionCreateDevice3(renderingDevice : Void*, iid : LibC::GUID*, dcompositionDevice : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionCreateDevice3(renderingDevice, iid, dcompositionDevice), "dcomp.dll"
    {% end %}
  end

  def dCompositionCreateSurfaceHandle(desiredAccess : UInt32, securityAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, surfaceHandle : Win32cr::Foundation::HANDLE*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionCreateSurfaceHandle(desiredAccess, securityAttributes, surfaceHandle), "dcomp.dll"
    {% end %}
  end

  def dCompositionAttachMouseWheelToHwnd(visual : Void*, hwnd : Win32cr::Foundation::HWND, enable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionAttachMouseWheelToHwnd(visual, hwnd, enable), "dcomp.dll"
    {% end %}
  end

  def dCompositionAttachMouseDragToHwnd(visual : Void*, hwnd : Win32cr::Foundation::HWND, enable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionAttachMouseDragToHwnd(visual, hwnd, enable), "dcomp.dll"
    {% end %}
  end

  def dCompositionGetFrameId(frameIdType : Win32cr::Graphics::DirectComposition::COMPOSITION_FRAME_ID_TYPE, frameId : UInt64*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionGetFrameId(frameIdType, frameId), "dcomp.dll"
    {% end %}
  end

  def dCompositionGetStatistics(frameId : UInt64, frameStats : Win32cr::Graphics::DirectComposition::COMPOSITION_FRAME_STATS*, targetIdCount : UInt32, targetIds : Win32cr::Graphics::DirectComposition::COMPOSITION_TARGET_ID*, actualTargetIdCount : UInt32*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionGetStatistics(frameId, frameStats, targetIdCount, targetIds, actualTargetIdCount), "dcomp.dll"
    {% end %}
  end

  def dCompositionGetTargetStatistics(frameId : UInt64, targetId : Win32cr::Graphics::DirectComposition::COMPOSITION_TARGET_ID*, targetStats : Win32cr::Graphics::DirectComposition::COMPOSITION_TARGET_STATS*) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionGetTargetStatistics(frameId, targetId, targetStats), "dcomp.dll"
    {% end %}
  end

  def dCompositionBoostCompositorClock(enable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionBoostCompositorClock(enable), "dcomp.dll"
    {% end %}
  end

  def dCompositionWaitForCompositorClock(count : UInt32, handles : Win32cr::Foundation::HANDLE*, timeoutInMs : UInt32) : UInt32
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.DCompositionWaitForCompositorClock(count, handles, timeoutInMs), "dcomp.dll"
    {% end %}
  end

  @[Link("dcomp")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun DCompositionCreateDevice(dxgiDevice : Void*, iid : LibC::GUID*, dcompositionDevice : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DCompositionCreateDevice2(renderingDevice : Void*, iid : LibC::GUID*, dcompositionDevice : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DCompositionCreateDevice3(renderingDevice : Void*, iid : LibC::GUID*, dcompositionDevice : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DCompositionCreateSurfaceHandle(desiredAccess : UInt32, securityAttributes : Win32cr::Security::SECURITY_ATTRIBUTES*, surfaceHandle : Win32cr::Foundation::HANDLE*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DCompositionAttachMouseWheelToHwnd(visual : Void*, hwnd : Win32cr::Foundation::HWND, enable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DCompositionAttachMouseDragToHwnd(visual : Void*, hwnd : Win32cr::Foundation::HWND, enable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DCompositionGetFrameId(frameIdType : Win32cr::Graphics::DirectComposition::COMPOSITION_FRAME_ID_TYPE, frameId : UInt64*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DCompositionGetStatistics(frameId : UInt64, frameStats : Win32cr::Graphics::DirectComposition::COMPOSITION_FRAME_STATS*, targetIdCount : UInt32, targetIds : Win32cr::Graphics::DirectComposition::COMPOSITION_TARGET_ID*, actualTargetIdCount : UInt32*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DCompositionGetTargetStatistics(frameId : UInt64, targetId : Win32cr::Graphics::DirectComposition::COMPOSITION_TARGET_ID*, targetStats : Win32cr::Graphics::DirectComposition::COMPOSITION_TARGET_STATS*) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DCompositionBoostCompositorClock(enable : Win32cr::Foundation::BOOL) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun DCompositionWaitForCompositorClock(count : UInt32, handles : Win32cr::Foundation::HANDLE*, timeoutInMs : UInt32) : UInt32

  end
  {% end %}
end