require "./../../foundation.cr"
require "./../../system/com.cr"
require "./../../libc_bridge.cr"

module Win32cr::AI::MachineLearning::WinML
  extend self
  WINML_TENSOR_DIMENSION_COUNT_MAX = 4_u32

  enum WINML_TENSOR_DATA_TYPE
    WINML_TENSOR_UNDEFINED = 0_i32
    WINML_TENSOR_FLOAT = 1_i32
    WINML_TENSOR_UINT8 = 2_i32
    WINML_TENSOR_INT8 = 3_i32
    WINML_TENSOR_UINT16 = 4_i32
    WINML_TENSOR_INT16 = 5_i32
    WINML_TENSOR_INT32 = 6_i32
    WINML_TENSOR_INT64 = 7_i32
    WINML_TENSOR_STRING = 8_i32
    WINML_TENSOR_BOOLEAN = 9_i32
    WINML_TENSOR_FLOAT16 = 10_i32
    WINML_TENSOR_DOUBLE = 11_i32
    WINML_TENSOR_UINT32 = 12_i32
    WINML_TENSOR_UINT64 = 13_i32
    WINML_TENSOR_COMPLEX64 = 14_i32
    WINML_TENSOR_COMPLEX128 = 15_i32
  end
  enum WINML_FEATURE_TYPE
    WINML_FEATURE_UNDEFINED = 0_i32
    WINML_FEATURE_TENSOR = 1_i32
    WINML_FEATURE_SEQUENCE = 2_i32
    WINML_FEATURE_MAP = 3_i32
    WINML_FEATURE_IMAGE = 4_i32
  end
  enum WINML_BINDING_TYPE
    WINML_BINDING_UNDEFINED = 0_i32
    WINML_BINDING_TENSOR = 1_i32
    WINML_BINDING_SEQUENCE = 2_i32
    WINML_BINDING_MAP = 3_i32
    WINML_BINDING_IMAGE = 4_i32
    WINML_BINDING_RESOURCE = 5_i32
  end
  enum WINML_RUNTIME_TYPE
    WINML_RUNTIME_CNTK = 0_i32
  end
  enum MLOperatorAttributeType : UInt32
    Undefined = 0_u32
    Float = 2_u32
    Int = 3_u32
    String = 4_u32
    FloatArray = 7_u32
    IntArray = 8_u32
    StringArray = 9_u32
  end
  enum MLOperatorTensorDataType : UInt32
    Undefined = 0_u32
    Float = 1_u32
    UInt8 = 2_u32
    Int8 = 3_u32
    UInt16 = 4_u32
    Int16 = 5_u32
    Int32 = 6_u32
    Int64 = 7_u32
    String = 8_u32
    Bool = 9_u32
    Float16 = 10_u32
    Double = 11_u32
    UInt32 = 12_u32
    UInt64 = 13_u32
    Complex64 = 14_u32
    Complex128 = 15_u32
  end
  enum MLOperatorEdgeType : UInt32
    Undefined = 0_u32
    Tensor = 1_u32
    SequenceTensor = 2_u32
    Primitive = 3_u32
  end
  @[Flags]
  enum MLOperatorParameterOptions : UInt32
    Single = 0_u32
    Optional = 1_u32
    Variadic = 2_u32
  end
  enum MLOperatorSchemaEdgeTypeFormat
    EdgeDescription = 0_i32
    Label = 1_i32
  end
  @[Flags]
  enum MLOperatorKernelOptions : UInt32
    AllowDynamicInputShapes = 1_u32
  end
  enum MLOperatorExecutionType : UInt32
    Undefined = 0_u32
    Cpu = 1_u32
    D3D12 = 2_u32
  end

  @[Extern]
  struct WINML_TENSOR_BINDING_DESC
    property data_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    property num_dimensions : UInt32
    property pShape : Int64*
    property data_size : UInt32
    property pData : Void*
    def initialize(@data_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE, @num_dimensions : UInt32, @pShape : Int64*, @data_size : UInt32, @pData : Void*)
    end
  end

  @[Extern]
  struct WINML_SEQUENCE_BINDING_DESC
    property element_count : UInt32
    property element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property pStrings : Win32cr::Foundation::PWSTR*
    property pInts : Int64*
    property pFloats : Float32*
    property pDoubles : Float64*
    def initialize(@pStrings : Win32cr::Foundation::PWSTR*, @pInts : Int64*, @pFloats : Float32*, @pDoubles : Float64*)
    end
    end

    def initialize(@element_count : UInt32, @element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct WINML_MAP_BINDING_DESC
    property element_count : UInt32
    property key_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    property anonymous1 : Anonymous1_e__Union_
    property fields : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    property anonymous2 : Anonymous2_e__Union_

    # Nested Type Anonymous1_e__Union_
    @[Extern(union: true)]
    struct Anonymous1_e__Union_
    property pStringKeys : Win32cr::Foundation::PWSTR*
    property pIntKeys : Int64*
    def initialize(@pStringKeys : Win32cr::Foundation::PWSTR*, @pIntKeys : Int64*)
    end
    end


    # Nested Type Anonymous2_e__Union_
    @[Extern(union: true)]
    struct Anonymous2_e__Union_
    property pStringFields : Win32cr::Foundation::PWSTR*
    property pIntFields : Int64*
    property pFloatFields : Float32*
    property pDoubleFields : Float64*
    def initialize(@pStringFields : Win32cr::Foundation::PWSTR*, @pIntFields : Int64*, @pFloatFields : Float32*, @pDoubleFields : Float64*)
    end
    end

    def initialize(@element_count : UInt32, @key_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE, @anonymous1 : Anonymous1_e__Union_, @fields : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE, @anonymous2 : Anonymous2_e__Union_)
    end
  end

  @[Extern]
  struct WINML_IMAGE_BINDING_DESC
    property element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    property num_dimensions : UInt32
    property pShape : Int64*
    property data_size : UInt32
    property pData : Void*
    def initialize(@element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE, @num_dimensions : UInt32, @pShape : Int64*, @data_size : UInt32, @pData : Void*)
    end
  end

  @[Extern]
  struct WINML_RESOURCE_BINDING_DESC
    property element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    property num_dimensions : UInt32
    property pShape : Int64*
    property pResource : Void*
    def initialize(@element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE, @num_dimensions : UInt32, @pShape : Int64*, @pResource : Void*)
    end
  end

  @[Extern]
  struct WINML_BINDING_DESC
    property name : Win32cr::Foundation::PWSTR
    property bind_type : Win32cr::AI::MachineLearning::WinML::WINML_BINDING_TYPE
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property tensor : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_BINDING_DESC
    property sequence : Win32cr::AI::MachineLearning::WinML::WINML_SEQUENCE_BINDING_DESC
    property map : Win32cr::AI::MachineLearning::WinML::WINML_MAP_BINDING_DESC
    property image : Win32cr::AI::MachineLearning::WinML::WINML_IMAGE_BINDING_DESC
    property resource : Win32cr::AI::MachineLearning::WinML::WINML_RESOURCE_BINDING_DESC
    def initialize(@tensor : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_BINDING_DESC, @sequence : Win32cr::AI::MachineLearning::WinML::WINML_SEQUENCE_BINDING_DESC, @map : Win32cr::AI::MachineLearning::WinML::WINML_MAP_BINDING_DESC, @image : Win32cr::AI::MachineLearning::WinML::WINML_IMAGE_BINDING_DESC, @resource : Win32cr::AI::MachineLearning::WinML::WINML_RESOURCE_BINDING_DESC)
    end
    end

    def initialize(@name : Win32cr::Foundation::PWSTR, @bind_type : Win32cr::AI::MachineLearning::WinML::WINML_BINDING_TYPE, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct WINML_TENSOR_VARIABLE_DESC
    property element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    property num_dimensions : UInt32
    property pShape : Int64*
    def initialize(@element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE, @num_dimensions : UInt32, @pShape : Int64*)
    end
  end

  @[Extern]
  struct WINML_SEQUENCE_VARIABLE_DESC
    property element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    def initialize(@element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE)
    end
  end

  @[Extern]
  struct WINML_MAP_VARIABLE_DESC
    property key_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    property fields : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    def initialize(@key_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE, @fields : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE)
    end
  end

  @[Extern]
  struct WINML_IMAGE_VARIABLE_DESC
    property element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE
    property num_dimensions : UInt32
    property pShape : Int64*
    def initialize(@element_type : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_DATA_TYPE, @num_dimensions : UInt32, @pShape : Int64*)
    end
  end

  @[Extern]
  struct WINML_VARIABLE_DESC
    property name : Win32cr::Foundation::PWSTR
    property description : Win32cr::Foundation::PWSTR
    property feature_type : Win32cr::AI::MachineLearning::WinML::WINML_FEATURE_TYPE
    property required : Win32cr::Foundation::BOOL
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property tensor : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_VARIABLE_DESC
    property sequence : Win32cr::AI::MachineLearning::WinML::WINML_SEQUENCE_VARIABLE_DESC
    property map : Win32cr::AI::MachineLearning::WinML::WINML_MAP_VARIABLE_DESC
    property image : Win32cr::AI::MachineLearning::WinML::WINML_IMAGE_VARIABLE_DESC
    def initialize(@tensor : Win32cr::AI::MachineLearning::WinML::WINML_TENSOR_VARIABLE_DESC, @sequence : Win32cr::AI::MachineLearning::WinML::WINML_SEQUENCE_VARIABLE_DESC, @map : Win32cr::AI::MachineLearning::WinML::WINML_MAP_VARIABLE_DESC, @image : Win32cr::AI::MachineLearning::WinML::WINML_IMAGE_VARIABLE_DESC)
    end
    end

    def initialize(@name : Win32cr::Foundation::PWSTR, @description : Win32cr::Foundation::PWSTR, @feature_type : Win32cr::AI::MachineLearning::WinML::WINML_FEATURE_TYPE, @required : Win32cr::Foundation::BOOL, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct WINML_MODEL_DESC
    property author : Win32cr::Foundation::PWSTR
    property name : Win32cr::Foundation::PWSTR
    property domain : Win32cr::Foundation::PWSTR
    property description : Win32cr::Foundation::PWSTR
    property version : LibC::UIntPtrT
    def initialize(@author : Win32cr::Foundation::PWSTR, @name : Win32cr::Foundation::PWSTR, @domain : Win32cr::Foundation::PWSTR, @description : Win32cr::Foundation::PWSTR, @version : LibC::UIntPtrT)
    end
  end

  @[Extern]
  struct MLOperatorEdgeDescription
    property edgeType : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeType
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property reserved : UInt64
    property tensorDataType : Win32cr::AI::MachineLearning::WinML::MLOperatorTensorDataType
    def initialize(@reserved : UInt64, @tensorDataType : Win32cr::AI::MachineLearning::WinML::MLOperatorTensorDataType)
    end
    end

    def initialize(@edgeType : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeType, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct MLOperatorSchemaEdgeDescription
    property options : Win32cr::AI::MachineLearning::WinML::MLOperatorParameterOptions
    property typeFormat : Win32cr::AI::MachineLearning::WinML::MLOperatorSchemaEdgeTypeFormat
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property reserved : Void*
    property typeLabel : Win32cr::Foundation::PSTR
    property edgeDescription : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription
    def initialize(@reserved : Void*, @typeLabel : Win32cr::Foundation::PSTR, @edgeDescription : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription)
    end
    end

    def initialize(@options : Win32cr::AI::MachineLearning::WinML::MLOperatorParameterOptions, @typeFormat : Win32cr::AI::MachineLearning::WinML::MLOperatorSchemaEdgeTypeFormat, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct MLOperatorEdgeTypeConstraint
    property typeLabel : Win32cr::Foundation::PSTR
    property allowedTypes : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*
    property allowedTypeCount : UInt32
    def initialize(@typeLabel : Win32cr::Foundation::PSTR, @allowedTypes : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*, @allowedTypeCount : UInt32)
    end
  end

  @[Extern]
  struct MLOperatorAttribute
    property name : Win32cr::Foundation::PSTR
    property type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType
    property required : UInt8
    def initialize(@name : Win32cr::Foundation::PSTR, @type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, @required : UInt8)
    end
  end

  @[Extern]
  struct MLOperatorAttributeNameValue
    property name : Win32cr::Foundation::PSTR
    property type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType
    property valueCount : UInt32
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property reserved : Void*
    property ints : Int64*
    property strings : Int8**
    property floats : Float32*
    def initialize(@reserved : Void*, @ints : Int64*, @strings : Int8**, @floats : Float32*)
    end
    end

    def initialize(@name : Win32cr::Foundation::PSTR, @type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, @valueCount : UInt32, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct MLOperatorSchemaDescription
    property name : Win32cr::Foundation::PSTR
    property operatorSetVersionAtLastChange : Int32
    property inputs : Win32cr::AI::MachineLearning::WinML::MLOperatorSchemaEdgeDescription*
    property inputCount : UInt32
    property outputs : Win32cr::AI::MachineLearning::WinML::MLOperatorSchemaEdgeDescription*
    property outputCount : UInt32
    property typeConstraints : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeTypeConstraint*
    property typeConstraintCount : UInt32
    property attributes : Win32cr::AI::MachineLearning::WinML::MLOperatorAttribute*
    property attributeCount : UInt32
    property defaultAttributes : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeNameValue*
    property defaultAttributeCount : UInt32
    def initialize(@name : Win32cr::Foundation::PSTR, @operatorSetVersionAtLastChange : Int32, @inputs : Win32cr::AI::MachineLearning::WinML::MLOperatorSchemaEdgeDescription*, @inputCount : UInt32, @outputs : Win32cr::AI::MachineLearning::WinML::MLOperatorSchemaEdgeDescription*, @outputCount : UInt32, @typeConstraints : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeTypeConstraint*, @typeConstraintCount : UInt32, @attributes : Win32cr::AI::MachineLearning::WinML::MLOperatorAttribute*, @attributeCount : UInt32, @defaultAttributes : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeNameValue*, @defaultAttributeCount : UInt32)
    end
  end

  @[Extern]
  struct MLOperatorSetId
    property domain : Win32cr::Foundation::PSTR
    property version : Int32
    def initialize(@domain : Win32cr::Foundation::PSTR, @version : Int32)
    end
  end

  @[Extern]
  struct MLOperatorKernelDescription
    property domain : Win32cr::Foundation::PSTR
    property name : Win32cr::Foundation::PSTR
    property minimumOperatorSetVersion : Int32
    property executionType : Win32cr::AI::MachineLearning::WinML::MLOperatorExecutionType
    property typeConstraints : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeTypeConstraint*
    property typeConstraintCount : UInt32
    property defaultAttributes : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeNameValue*
    property defaultAttributeCount : UInt32
    property options : Win32cr::AI::MachineLearning::WinML::MLOperatorKernelOptions
    property executionOptions : UInt32
    def initialize(@domain : Win32cr::Foundation::PSTR, @name : Win32cr::Foundation::PSTR, @minimumOperatorSetVersion : Int32, @executionType : Win32cr::AI::MachineLearning::WinML::MLOperatorExecutionType, @typeConstraints : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeTypeConstraint*, @typeConstraintCount : UInt32, @defaultAttributes : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeNameValue*, @defaultAttributeCount : UInt32, @options : Win32cr::AI::MachineLearning::WinML::MLOperatorKernelOptions, @executionOptions : UInt32)
    end
  end

  @[Extern]
  struct IWinMLModelVtable
    getter query_interface : Proc(IWinMLModel*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWinMLModel*, UInt32)
    getter release : Proc(IWinMLModel*, UInt32)
    getter get_description : Proc(IWinMLModel*, Win32cr::AI::MachineLearning::WinML::WINML_MODEL_DESC**, Win32cr::Foundation::HRESULT)
    getter enumerate_metadata : Proc(IWinMLModel*, UInt32, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::PWSTR*, Win32cr::Foundation::HRESULT)
    getter enumerate_model_inputs : Proc(IWinMLModel*, UInt32, Win32cr::AI::MachineLearning::WinML::WINML_VARIABLE_DESC**, Win32cr::Foundation::HRESULT)
    getter enumerate_model_outputs : Proc(IWinMLModel*, UInt32, Win32cr::AI::MachineLearning::WinML::WINML_VARIABLE_DESC**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_description, @enumerate_metadata, @enumerate_model_inputs, @enumerate_model_outputs)
    end
  end

  @[Extern]
  struct IWinMLModel
    GUID = LibC::GUID.new(0xe2eeb6a9_u32, 0xf31f_u16, 0x4055_u16, StaticArray[0xa5_u8, 0x21_u8, 0xe3_u8, 0xb_u8, 0x5b_u8, 0x33_u8, 0x66_u8, 0x4a_u8])
    getter lpVtbl : IWinMLModelVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWinMLModel*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWinMLModel*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWinMLModel*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_description(this : IWinMLModel*, ppDescription : Win32cr::AI::MachineLearning::WinML::WINML_MODEL_DESC**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_description.call(this, ppDescription)
    end
    def enumerate_metadata(this : IWinMLModel*, index : UInt32, pKey : Win32cr::Foundation::PWSTR*, pValue : Win32cr::Foundation::PWSTR*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_metadata.call(this, index, pKey, pValue)
    end
    def enumerate_model_inputs(this : IWinMLModel*, index : UInt32, ppInputDescriptor : Win32cr::AI::MachineLearning::WinML::WINML_VARIABLE_DESC**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_model_inputs.call(this, index, ppInputDescriptor)
    end
    def enumerate_model_outputs(this : IWinMLModel*, index : UInt32, ppOutputDescriptor : Win32cr::AI::MachineLearning::WinML::WINML_VARIABLE_DESC**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.enumerate_model_outputs.call(this, index, ppOutputDescriptor)
    end

  end

  @[Extern]
  struct IWinMLEvaluationContextVtable
    getter query_interface : Proc(IWinMLEvaluationContext*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWinMLEvaluationContext*, UInt32)
    getter release : Proc(IWinMLEvaluationContext*, UInt32)
    getter bind_value : Proc(IWinMLEvaluationContext*, Win32cr::AI::MachineLearning::WinML::WINML_BINDING_DESC*, Win32cr::Foundation::HRESULT)
    getter get_value_by_name : Proc(IWinMLEvaluationContext*, Win32cr::Foundation::PWSTR, Win32cr::AI::MachineLearning::WinML::WINML_BINDING_DESC**, Win32cr::Foundation::HRESULT)
    getter clear : Proc(IWinMLEvaluationContext*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @bind_value, @get_value_by_name, @clear)
    end
  end

  @[Extern]
  struct IWinMLEvaluationContext
    GUID = LibC::GUID.new(0x95848f9e_u32, 0x583d_u16, 0x4054_u16, StaticArray[0xaf_u8, 0x12_u8, 0x91_u8, 0x63_u8, 0x87_u8, 0xcd_u8, 0x84_u8, 0x26_u8])
    getter lpVtbl : IWinMLEvaluationContextVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWinMLEvaluationContext*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWinMLEvaluationContext*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWinMLEvaluationContext*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def bind_value(this : IWinMLEvaluationContext*, pDescriptor : Win32cr::AI::MachineLearning::WinML::WINML_BINDING_DESC*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.bind_value.call(this, pDescriptor)
    end
    def get_value_by_name(this : IWinMLEvaluationContext*, name : Win32cr::Foundation::PWSTR, pDescriptor : Win32cr::AI::MachineLearning::WinML::WINML_BINDING_DESC**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_value_by_name.call(this, name, pDescriptor)
    end
    def clear(this : IWinMLEvaluationContext*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.clear.call(this)
    end

  end

  @[Extern]
  struct IWinMLRuntimeVtable
    getter query_interface : Proc(IWinMLRuntime*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWinMLRuntime*, UInt32)
    getter release : Proc(IWinMLRuntime*, UInt32)
    getter load_model : Proc(IWinMLRuntime*, Win32cr::Foundation::PWSTR, Void**, Win32cr::Foundation::HRESULT)
    getter create_evaluation_context : Proc(IWinMLRuntime*, Void*, Void**, Win32cr::Foundation::HRESULT)
    getter evaluate_model : Proc(IWinMLRuntime*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @load_model, @create_evaluation_context, @evaluate_model)
    end
  end

  @[Extern]
  struct IWinMLRuntime
    GUID = LibC::GUID.new(0xa0425329_u32, 0x40ae_u16, 0x48d9_u16, StaticArray[0xbc_u8, 0xe3_u8, 0x82_u8, 0x9e_u8, 0xf7_u8, 0xb8_u8, 0xa4_u8, 0x1a_u8])
    getter lpVtbl : IWinMLRuntimeVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWinMLRuntime*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWinMLRuntime*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWinMLRuntime*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def load_model(this : IWinMLRuntime*, path : Win32cr::Foundation::PWSTR, ppModel : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.load_model.call(this, path, ppModel)
    end
    def create_evaluation_context(this : IWinMLRuntime*, device : Void*, ppContext : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_evaluation_context.call(this, device, ppContext)
    end
    def evaluate_model(this : IWinMLRuntime*, pContext : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.evaluate_model.call(this, pContext)
    end

  end

  @[Extern]
  struct IWinMLRuntimeFactoryVtable
    getter query_interface : Proc(IWinMLRuntimeFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IWinMLRuntimeFactory*, UInt32)
    getter release : Proc(IWinMLRuntimeFactory*, UInt32)
    getter create_runtime : Proc(IWinMLRuntimeFactory*, Win32cr::AI::MachineLearning::WinML::WINML_RUNTIME_TYPE, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_runtime)
    end
  end

  @[Extern]
  struct IWinMLRuntimeFactory
    GUID = LibC::GUID.new(0xa807b84d_u32, 0x4ae5_u16, 0x4bc0_u16, StaticArray[0xa7_u8, 0x6a_u8, 0x94_u8, 0x1a_u8, 0xa2_u8, 0x46_u8, 0xbd_u8, 0x41_u8])
    getter lpVtbl : IWinMLRuntimeFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IWinMLRuntimeFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IWinMLRuntimeFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IWinMLRuntimeFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_runtime(this : IWinMLRuntimeFactory*, runtime_type : Win32cr::AI::MachineLearning::WinML::WINML_RUNTIME_TYPE, ppRuntime : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_runtime.call(this, runtime_type, ppRuntime)
    end

  end

  @[Extern]
  struct IMLOperatorAttributesVtable
    getter query_interface : Proc(IMLOperatorAttributes*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorAttributes*, UInt32)
    getter release : Proc(IMLOperatorAttributes*, UInt32)
    getter get_attribute_element_count : Proc(IMLOperatorAttributes*, Win32cr::Foundation::PSTR, Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_attribute : Proc(IMLOperatorAttributes*, Win32cr::Foundation::PSTR, Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, UInt32, LibC::UIntPtrT, Void*, Win32cr::Foundation::HRESULT)
    getter get_string_attribute_element_length : Proc(IMLOperatorAttributes*, Win32cr::Foundation::PSTR, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_string_attribute_element : Proc(IMLOperatorAttributes*, Win32cr::Foundation::PSTR, UInt32, UInt32, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_attribute_element_count, @get_attribute, @get_string_attribute_element_length, @get_string_attribute_element)
    end
  end

  @[Extern]
  struct IMLOperatorAttributes
    GUID = LibC::GUID.new(0x4b1b1759_u32, 0xec40_u16, 0x466c_u16, StaticArray[0xaa_u8, 0xb4_u8, 0xbe_u8, 0xb5_u8, 0x34_u8, 0x7f_u8, 0xd2_u8, 0x4c_u8])
    getter lpVtbl : IMLOperatorAttributesVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorAttributes*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorAttributes*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorAttributes*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_attribute_element_count(this : IMLOperatorAttributes*, name : Win32cr::Foundation::PSTR, type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, elementCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_attribute_element_count.call(this, name, type__, elementCount)
    end
    def get_attribute(this : IMLOperatorAttributes*, name : Win32cr::Foundation::PSTR, type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, elementCount : UInt32, elementByteSize : LibC::UIntPtrT, value : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_attribute.call(this, name, type__, elementCount, elementByteSize, value)
    end
    def get_string_attribute_element_length(this : IMLOperatorAttributes*, name : Win32cr::Foundation::PSTR, elementIndex : UInt32, attributeElementByteSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_attribute_element_length.call(this, name, elementIndex, attributeElementByteSize)
    end
    def get_string_attribute_element(this : IMLOperatorAttributes*, name : Win32cr::Foundation::PSTR, elementIndex : UInt32, attributeElementByteSize : UInt32, attributeElement : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_attribute_element.call(this, name, elementIndex, attributeElementByteSize, attributeElement)
    end

  end

  @[Extern]
  struct IMLOperatorTensorShapeDescriptionVtable
    getter query_interface : Proc(IMLOperatorTensorShapeDescription*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorTensorShapeDescription*, UInt32)
    getter release : Proc(IMLOperatorTensorShapeDescription*, UInt32)
    getter get_input_tensor_dimension_count : Proc(IMLOperatorTensorShapeDescription*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_input_tensor_shape : Proc(IMLOperatorTensorShapeDescription*, UInt32, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter has_output_shape_description : Proc(IMLOperatorTensorShapeDescription*, Bool)
    getter get_output_tensor_dimension_count : Proc(IMLOperatorTensorShapeDescription*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_output_tensor_shape : Proc(IMLOperatorTensorShapeDescription*, UInt32, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_input_tensor_dimension_count, @get_input_tensor_shape, @has_output_shape_description, @get_output_tensor_dimension_count, @get_output_tensor_shape)
    end
  end

  @[Extern]
  struct IMLOperatorTensorShapeDescription
    GUID = LibC::GUID.new(0xf20e8cbe_u32, 0x3b28_u16, 0x4248_u16, StaticArray[0xbe_u8, 0x95_u8, 0xf9_u8, 0x6f_u8, 0xbc_u8, 0x6e_u8, 0x46_u8, 0x43_u8])
    getter lpVtbl : IMLOperatorTensorShapeDescriptionVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorTensorShapeDescription*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorTensorShapeDescription*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorTensorShapeDescription*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_input_tensor_dimension_count(this : IMLOperatorTensorShapeDescription*, inputIndex : UInt32, dimensionCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_tensor_dimension_count.call(this, inputIndex, dimensionCount)
    end
    def get_input_tensor_shape(this : IMLOperatorTensorShapeDescription*, inputIndex : UInt32, dimensionCount : UInt32, dimensions : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_tensor_shape.call(this, inputIndex, dimensionCount, dimensions)
    end
    def has_output_shape_description(this : IMLOperatorTensorShapeDescription*) : Bool
      @lpVtbl.try &.value.has_output_shape_description.call(this)
    end
    def get_output_tensor_dimension_count(this : IMLOperatorTensorShapeDescription*, outputIndex : UInt32, dimensionCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_tensor_dimension_count.call(this, outputIndex, dimensionCount)
    end
    def get_output_tensor_shape(this : IMLOperatorTensorShapeDescription*, outputIndex : UInt32, dimensionCount : UInt32, dimensions : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_tensor_shape.call(this, outputIndex, dimensionCount, dimensions)
    end

  end

  @[Extern]
  struct IMLOperatorKernelCreationContextVtable
    getter query_interface : Proc(IMLOperatorKernelCreationContext*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorKernelCreationContext*, UInt32)
    getter release : Proc(IMLOperatorKernelCreationContext*, UInt32)
    getter get_attribute_element_count : Proc(IMLOperatorKernelCreationContext*, Win32cr::Foundation::PSTR, Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_attribute : Proc(IMLOperatorKernelCreationContext*, Win32cr::Foundation::PSTR, Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, UInt32, LibC::UIntPtrT, Void*, Win32cr::Foundation::HRESULT)
    getter get_string_attribute_element_length : Proc(IMLOperatorKernelCreationContext*, Win32cr::Foundation::PSTR, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_string_attribute_element : Proc(IMLOperatorKernelCreationContext*, Win32cr::Foundation::PSTR, UInt32, UInt32, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    getter get_input_count : Proc(IMLOperatorKernelCreationContext*, UInt32)
    getter get_output_count : Proc(IMLOperatorKernelCreationContext*, UInt32)
    getter is_input_valid : Proc(IMLOperatorKernelCreationContext*, UInt32, Bool)
    getter is_output_valid : Proc(IMLOperatorKernelCreationContext*, UInt32, Bool)
    getter get_input_edge_description : Proc(IMLOperatorKernelCreationContext*, UInt32, Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*, Win32cr::Foundation::HRESULT)
    getter get_output_edge_description : Proc(IMLOperatorKernelCreationContext*, UInt32, Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*, Win32cr::Foundation::HRESULT)
    getter has_tensor_shape_description : Proc(IMLOperatorKernelCreationContext*, Bool)
    getter get_tensor_shape_description : Proc(IMLOperatorKernelCreationContext*, Void**, Win32cr::Foundation::HRESULT)
    getter get_execution_interface : Proc(IMLOperatorKernelCreationContext*, Void**, Void)
    def initialize(@query_interface, @add_ref, @release, @get_attribute_element_count, @get_attribute, @get_string_attribute_element_length, @get_string_attribute_element, @get_input_count, @get_output_count, @is_input_valid, @is_output_valid, @get_input_edge_description, @get_output_edge_description, @has_tensor_shape_description, @get_tensor_shape_description, @get_execution_interface)
    end
  end

  @[Extern]
  struct IMLOperatorKernelCreationContext
    GUID = LibC::GUID.new(0x5459b53d_u32, 0xa0fc_u16, 0x4665_u16, StaticArray[0xad_u8, 0xdd_u8, 0x70_u8, 0x17_u8, 0x1e_u8, 0xf7_u8, 0xe6_u8, 0x31_u8])
    getter lpVtbl : IMLOperatorKernelCreationContextVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorKernelCreationContext*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorKernelCreationContext*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorKernelCreationContext*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_attribute_element_count(this : IMLOperatorKernelCreationContext*, name : Win32cr::Foundation::PSTR, type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, elementCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_attribute_element_count.call(this, name, type__, elementCount)
    end
    def get_attribute(this : IMLOperatorKernelCreationContext*, name : Win32cr::Foundation::PSTR, type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, elementCount : UInt32, elementByteSize : LibC::UIntPtrT, value : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_attribute.call(this, name, type__, elementCount, elementByteSize, value)
    end
    def get_string_attribute_element_length(this : IMLOperatorKernelCreationContext*, name : Win32cr::Foundation::PSTR, elementIndex : UInt32, attributeElementByteSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_attribute_element_length.call(this, name, elementIndex, attributeElementByteSize)
    end
    def get_string_attribute_element(this : IMLOperatorKernelCreationContext*, name : Win32cr::Foundation::PSTR, elementIndex : UInt32, attributeElementByteSize : UInt32, attributeElement : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_attribute_element.call(this, name, elementIndex, attributeElementByteSize, attributeElement)
    end
    def get_input_count(this : IMLOperatorKernelCreationContext*) : UInt32
      @lpVtbl.try &.value.get_input_count.call(this)
    end
    def get_output_count(this : IMLOperatorKernelCreationContext*) : UInt32
      @lpVtbl.try &.value.get_output_count.call(this)
    end
    def is_input_valid(this : IMLOperatorKernelCreationContext*, inputIndex : UInt32) : Bool
      @lpVtbl.try &.value.is_input_valid.call(this, inputIndex)
    end
    def is_output_valid(this : IMLOperatorKernelCreationContext*, outputIndex : UInt32) : Bool
      @lpVtbl.try &.value.is_output_valid.call(this, outputIndex)
    end
    def get_input_edge_description(this : IMLOperatorKernelCreationContext*, inputIndex : UInt32, edgeDescription : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_edge_description.call(this, inputIndex, edgeDescription)
    end
    def get_output_edge_description(this : IMLOperatorKernelCreationContext*, outputIndex : UInt32, edgeDescription : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_edge_description.call(this, outputIndex, edgeDescription)
    end
    def has_tensor_shape_description(this : IMLOperatorKernelCreationContext*) : Bool
      @lpVtbl.try &.value.has_tensor_shape_description.call(this)
    end
    def get_tensor_shape_description(this : IMLOperatorKernelCreationContext*, shapeDescription : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_tensor_shape_description.call(this, shapeDescription)
    end
    def get_execution_interface(this : IMLOperatorKernelCreationContext*, executionObject : Void**) : Void
      @lpVtbl.try &.value.get_execution_interface.call(this, executionObject)
    end

  end

  @[Extern]
  struct IMLOperatorTensorVtable
    getter query_interface : Proc(IMLOperatorTensor*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorTensor*, UInt32)
    getter release : Proc(IMLOperatorTensor*, UInt32)
    getter get_dimension_count : Proc(IMLOperatorTensor*, UInt32)
    getter get_shape : Proc(IMLOperatorTensor*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_tensor_data_type : Proc(IMLOperatorTensor*, Win32cr::AI::MachineLearning::WinML::MLOperatorTensorDataType)
    getter is_cpu_data : Proc(IMLOperatorTensor*, Bool)
    getter is_data_interface : Proc(IMLOperatorTensor*, Bool)
    getter get_data : Proc(IMLOperatorTensor*, Void*)
    getter get_data_interface : Proc(IMLOperatorTensor*, Void**, Void)
    def initialize(@query_interface, @add_ref, @release, @get_dimension_count, @get_shape, @get_tensor_data_type, @is_cpu_data, @is_data_interface, @get_data, @get_data_interface)
    end
  end

  @[Extern]
  struct IMLOperatorTensor
    GUID = LibC::GUID.new(0x7fe41f41_u32, 0xf430_u16, 0x440e_u16, StaticArray[0xae_u8, 0xce_u8, 0x54_u8, 0x41_u8, 0x6d_u8, 0xc8_u8, 0xb9_u8, 0xdb_u8])
    getter lpVtbl : IMLOperatorTensorVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorTensor*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorTensor*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorTensor*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_dimension_count(this : IMLOperatorTensor*) : UInt32
      @lpVtbl.try &.value.get_dimension_count.call(this)
    end
    def get_shape(this : IMLOperatorTensor*, dimensionCount : UInt32, dimensions : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_shape.call(this, dimensionCount, dimensions)
    end
    def get_tensor_data_type(this : IMLOperatorTensor*) : Win32cr::AI::MachineLearning::WinML::MLOperatorTensorDataType
      @lpVtbl.try &.value.get_tensor_data_type.call(this)
    end
    def is_cpu_data(this : IMLOperatorTensor*) : Bool
      @lpVtbl.try &.value.is_cpu_data.call(this)
    end
    def is_data_interface(this : IMLOperatorTensor*) : Bool
      @lpVtbl.try &.value.is_data_interface.call(this)
    end
    def get_data(this : IMLOperatorTensor*) : Void*
      @lpVtbl.try &.value.get_data.call(this)
    end
    def get_data_interface(this : IMLOperatorTensor*, dataInterface : Void**) : Void
      @lpVtbl.try &.value.get_data_interface.call(this, dataInterface)
    end

  end

  @[Extern]
  struct IMLOperatorKernelContextVtable
    getter query_interface : Proc(IMLOperatorKernelContext*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorKernelContext*, UInt32)
    getter release : Proc(IMLOperatorKernelContext*, UInt32)
    getter get_input_tensor : Proc(IMLOperatorKernelContext*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter get_output_tensor_1 : Proc(IMLOperatorKernelContext*, UInt32, UInt32, UInt32*, Void**, Win32cr::Foundation::HRESULT)
    getter get_output_tensor_2 : Proc(IMLOperatorKernelContext*, UInt32, Void**, Win32cr::Foundation::HRESULT)
    getter allocate_temporary_data : Proc(IMLOperatorKernelContext*, LibC::UIntPtrT, Void**, Win32cr::Foundation::HRESULT)
    getter get_execution_interface : Proc(IMLOperatorKernelContext*, Void**, Void)
    def initialize(@query_interface, @add_ref, @release, @get_input_tensor, @get_output_tensor_1, @get_output_tensor_2, @allocate_temporary_data, @get_execution_interface)
    end
  end

  @[Extern]
  struct IMLOperatorKernelContext
    GUID = LibC::GUID.new(0x82536a28_u32, 0xf022_u16, 0x4769_u16, StaticArray[0x9d_u8, 0x3f_u8, 0x8b_u8, 0x27_u8, 0x8f_u8, 0x84_u8, 0xc0_u8, 0xc3_u8])
    getter lpVtbl : IMLOperatorKernelContextVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorKernelContext*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorKernelContext*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorKernelContext*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_input_tensor(this : IMLOperatorKernelContext*, inputIndex : UInt32, tensor : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_tensor.call(this, inputIndex, tensor)
    end
    def get_output_tensor_1(this : IMLOperatorKernelContext*, outputIndex : UInt32, dimensionCount : UInt32, dimensionSizes : UInt32*, tensor : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_tensor_1.call(this, outputIndex, dimensionCount, dimensionSizes, tensor)
    end
    def get_output_tensor_2(this : IMLOperatorKernelContext*, outputIndex : UInt32, tensor : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_output_tensor_2.call(this, outputIndex, tensor)
    end
    def allocate_temporary_data(this : IMLOperatorKernelContext*, size : LibC::UIntPtrT, data : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.allocate_temporary_data.call(this, size, data)
    end
    def get_execution_interface(this : IMLOperatorKernelContext*, executionObject : Void**) : Void
      @lpVtbl.try &.value.get_execution_interface.call(this, executionObject)
    end

  end

  @[Extern]
  struct IMLOperatorKernelVtable
    getter query_interface : Proc(IMLOperatorKernel*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorKernel*, UInt32)
    getter release : Proc(IMLOperatorKernel*, UInt32)
    getter compute : Proc(IMLOperatorKernel*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @compute)
    end
  end

  @[Extern]
  struct IMLOperatorKernel
    GUID = LibC::GUID.new(0x11c4b4a0_u32, 0xb467_u16, 0x4eaa_u16, StaticArray[0xa1_u8, 0xa6_u8, 0xb9_u8, 0x61_u8, 0xd8_u8, 0xd0_u8, 0xed_u8, 0x79_u8])
    getter lpVtbl : IMLOperatorKernelVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorKernel*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorKernel*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorKernel*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def compute(this : IMLOperatorKernel*, context : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.compute.call(this, context)
    end

  end

  @[Extern]
  struct IMLOperatorShapeInferenceContextVtable
    getter query_interface : Proc(IMLOperatorShapeInferenceContext*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorShapeInferenceContext*, UInt32)
    getter release : Proc(IMLOperatorShapeInferenceContext*, UInt32)
    getter get_attribute_element_count : Proc(IMLOperatorShapeInferenceContext*, Win32cr::Foundation::PSTR, Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_attribute : Proc(IMLOperatorShapeInferenceContext*, Win32cr::Foundation::PSTR, Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, UInt32, LibC::UIntPtrT, Void*, Win32cr::Foundation::HRESULT)
    getter get_string_attribute_element_length : Proc(IMLOperatorShapeInferenceContext*, Win32cr::Foundation::PSTR, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_string_attribute_element : Proc(IMLOperatorShapeInferenceContext*, Win32cr::Foundation::PSTR, UInt32, UInt32, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    getter get_input_count : Proc(IMLOperatorShapeInferenceContext*, UInt32)
    getter get_output_count : Proc(IMLOperatorShapeInferenceContext*, UInt32)
    getter is_input_valid : Proc(IMLOperatorShapeInferenceContext*, UInt32, Bool)
    getter is_output_valid : Proc(IMLOperatorShapeInferenceContext*, UInt32, Bool)
    getter get_input_edge_description : Proc(IMLOperatorShapeInferenceContext*, UInt32, Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*, Win32cr::Foundation::HRESULT)
    getter get_input_tensor_dimension_count : Proc(IMLOperatorShapeInferenceContext*, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_input_tensor_shape : Proc(IMLOperatorShapeInferenceContext*, UInt32, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter set_output_tensor_shape : Proc(IMLOperatorShapeInferenceContext*, UInt32, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_attribute_element_count, @get_attribute, @get_string_attribute_element_length, @get_string_attribute_element, @get_input_count, @get_output_count, @is_input_valid, @is_output_valid, @get_input_edge_description, @get_input_tensor_dimension_count, @get_input_tensor_shape, @set_output_tensor_shape)
    end
  end

  @[Extern]
  struct IMLOperatorShapeInferenceContext
    GUID = LibC::GUID.new(0x105b6b29_u32, 0x5408_u16, 0x4a68_u16, StaticArray[0x99_u8, 0x59_u8, 0x9_u8, 0xb5_u8, 0x95_u8, 0x5a_u8, 0x34_u8, 0x92_u8])
    getter lpVtbl : IMLOperatorShapeInferenceContextVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorShapeInferenceContext*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorShapeInferenceContext*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorShapeInferenceContext*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_attribute_element_count(this : IMLOperatorShapeInferenceContext*, name : Win32cr::Foundation::PSTR, type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, elementCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_attribute_element_count.call(this, name, type__, elementCount)
    end
    def get_attribute(this : IMLOperatorShapeInferenceContext*, name : Win32cr::Foundation::PSTR, type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, elementCount : UInt32, elementByteSize : LibC::UIntPtrT, value : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_attribute.call(this, name, type__, elementCount, elementByteSize, value)
    end
    def get_string_attribute_element_length(this : IMLOperatorShapeInferenceContext*, name : Win32cr::Foundation::PSTR, elementIndex : UInt32, attributeElementByteSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_attribute_element_length.call(this, name, elementIndex, attributeElementByteSize)
    end
    def get_string_attribute_element(this : IMLOperatorShapeInferenceContext*, name : Win32cr::Foundation::PSTR, elementIndex : UInt32, attributeElementByteSize : UInt32, attributeElement : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_attribute_element.call(this, name, elementIndex, attributeElementByteSize, attributeElement)
    end
    def get_input_count(this : IMLOperatorShapeInferenceContext*) : UInt32
      @lpVtbl.try &.value.get_input_count.call(this)
    end
    def get_output_count(this : IMLOperatorShapeInferenceContext*) : UInt32
      @lpVtbl.try &.value.get_output_count.call(this)
    end
    def is_input_valid(this : IMLOperatorShapeInferenceContext*, inputIndex : UInt32) : Bool
      @lpVtbl.try &.value.is_input_valid.call(this, inputIndex)
    end
    def is_output_valid(this : IMLOperatorShapeInferenceContext*, outputIndex : UInt32) : Bool
      @lpVtbl.try &.value.is_output_valid.call(this, outputIndex)
    end
    def get_input_edge_description(this : IMLOperatorShapeInferenceContext*, inputIndex : UInt32, edgeDescription : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_edge_description.call(this, inputIndex, edgeDescription)
    end
    def get_input_tensor_dimension_count(this : IMLOperatorShapeInferenceContext*, inputIndex : UInt32, dimensionCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_tensor_dimension_count.call(this, inputIndex, dimensionCount)
    end
    def get_input_tensor_shape(this : IMLOperatorShapeInferenceContext*, inputIndex : UInt32, dimensionCount : UInt32, dimensions : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_tensor_shape.call(this, inputIndex, dimensionCount, dimensions)
    end
    def set_output_tensor_shape(this : IMLOperatorShapeInferenceContext*, outputIndex : UInt32, dimensionCount : UInt32, dimensions : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_output_tensor_shape.call(this, outputIndex, dimensionCount, dimensions)
    end

  end

  @[Extern]
  struct IMLOperatorTypeInferenceContextVtable
    getter query_interface : Proc(IMLOperatorTypeInferenceContext*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorTypeInferenceContext*, UInt32)
    getter release : Proc(IMLOperatorTypeInferenceContext*, UInt32)
    getter get_attribute_element_count : Proc(IMLOperatorTypeInferenceContext*, Win32cr::Foundation::PSTR, Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_attribute : Proc(IMLOperatorTypeInferenceContext*, Win32cr::Foundation::PSTR, Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, UInt32, LibC::UIntPtrT, Void*, Win32cr::Foundation::HRESULT)
    getter get_string_attribute_element_length : Proc(IMLOperatorTypeInferenceContext*, Win32cr::Foundation::PSTR, UInt32, UInt32*, Win32cr::Foundation::HRESULT)
    getter get_string_attribute_element : Proc(IMLOperatorTypeInferenceContext*, Win32cr::Foundation::PSTR, UInt32, UInt32, Win32cr::Foundation::PSTR, Win32cr::Foundation::HRESULT)
    getter get_input_count : Proc(IMLOperatorTypeInferenceContext*, UInt32)
    getter get_output_count : Proc(IMLOperatorTypeInferenceContext*, UInt32)
    getter is_input_valid : Proc(IMLOperatorTypeInferenceContext*, UInt32, Bool)
    getter is_output_valid : Proc(IMLOperatorTypeInferenceContext*, UInt32, Bool)
    getter get_input_edge_description : Proc(IMLOperatorTypeInferenceContext*, UInt32, Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*, Win32cr::Foundation::HRESULT)
    getter set_output_edge_description : Proc(IMLOperatorTypeInferenceContext*, UInt32, Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @get_attribute_element_count, @get_attribute, @get_string_attribute_element_length, @get_string_attribute_element, @get_input_count, @get_output_count, @is_input_valid, @is_output_valid, @get_input_edge_description, @set_output_edge_description)
    end
  end

  @[Extern]
  struct IMLOperatorTypeInferenceContext
    GUID = LibC::GUID.new(0xec893bb1_u32, 0xf938_u16, 0x427b_u16, StaticArray[0x84_u8, 0x88_u8, 0xc8_u8, 0xdc_u8, 0xf7_u8, 0x75_u8, 0xf1_u8, 0x38_u8])
    getter lpVtbl : IMLOperatorTypeInferenceContextVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorTypeInferenceContext*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorTypeInferenceContext*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorTypeInferenceContext*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def get_attribute_element_count(this : IMLOperatorTypeInferenceContext*, name : Win32cr::Foundation::PSTR, type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, elementCount : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_attribute_element_count.call(this, name, type__, elementCount)
    end
    def get_attribute(this : IMLOperatorTypeInferenceContext*, name : Win32cr::Foundation::PSTR, type__ : Win32cr::AI::MachineLearning::WinML::MLOperatorAttributeType, elementCount : UInt32, elementByteSize : LibC::UIntPtrT, value : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_attribute.call(this, name, type__, elementCount, elementByteSize, value)
    end
    def get_string_attribute_element_length(this : IMLOperatorTypeInferenceContext*, name : Win32cr::Foundation::PSTR, elementIndex : UInt32, attributeElementByteSize : UInt32*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_attribute_element_length.call(this, name, elementIndex, attributeElementByteSize)
    end
    def get_string_attribute_element(this : IMLOperatorTypeInferenceContext*, name : Win32cr::Foundation::PSTR, elementIndex : UInt32, attributeElementByteSize : UInt32, attributeElement : Win32cr::Foundation::PSTR) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_string_attribute_element.call(this, name, elementIndex, attributeElementByteSize, attributeElement)
    end
    def get_input_count(this : IMLOperatorTypeInferenceContext*) : UInt32
      @lpVtbl.try &.value.get_input_count.call(this)
    end
    def get_output_count(this : IMLOperatorTypeInferenceContext*) : UInt32
      @lpVtbl.try &.value.get_output_count.call(this)
    end
    def is_input_valid(this : IMLOperatorTypeInferenceContext*, inputIndex : UInt32) : Bool
      @lpVtbl.try &.value.is_input_valid.call(this, inputIndex)
    end
    def is_output_valid(this : IMLOperatorTypeInferenceContext*, outputIndex : UInt32) : Bool
      @lpVtbl.try &.value.is_output_valid.call(this, outputIndex)
    end
    def get_input_edge_description(this : IMLOperatorTypeInferenceContext*, inputIndex : UInt32, edgeDescription : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.get_input_edge_description.call(this, inputIndex, edgeDescription)
    end
    def set_output_edge_description(this : IMLOperatorTypeInferenceContext*, outputIndex : UInt32, edgeDescription : Win32cr::AI::MachineLearning::WinML::MLOperatorEdgeDescription*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.set_output_edge_description.call(this, outputIndex, edgeDescription)
    end

  end

  @[Extern]
  struct IMLOperatorTypeInferrerVtable
    getter query_interface : Proc(IMLOperatorTypeInferrer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorTypeInferrer*, UInt32)
    getter release : Proc(IMLOperatorTypeInferrer*, UInt32)
    getter infer_output_types : Proc(IMLOperatorTypeInferrer*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @infer_output_types)
    end
  end

  @[Extern]
  struct IMLOperatorTypeInferrer
    GUID = LibC::GUID.new(0x781aeb48_u32, 0x9bcb_u16, 0x4797_u16, StaticArray[0xbf_u8, 0x77_u8, 0x8b_u8, 0xf4_u8, 0x55_u8, 0x21_u8, 0x7b_u8, 0xeb_u8])
    getter lpVtbl : IMLOperatorTypeInferrerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorTypeInferrer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorTypeInferrer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorTypeInferrer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def infer_output_types(this : IMLOperatorTypeInferrer*, context : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.infer_output_types.call(this, context)
    end

  end

  @[Extern]
  struct IMLOperatorShapeInferrerVtable
    getter query_interface : Proc(IMLOperatorShapeInferrer*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorShapeInferrer*, UInt32)
    getter release : Proc(IMLOperatorShapeInferrer*, UInt32)
    getter infer_output_shapes : Proc(IMLOperatorShapeInferrer*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @infer_output_shapes)
    end
  end

  @[Extern]
  struct IMLOperatorShapeInferrer
    GUID = LibC::GUID.new(0x540be5be_u32, 0xa6c9_u16, 0x40ee_u16, StaticArray[0x83_u8, 0xf6_u8, 0xd2_u8, 0xb8_u8, 0xb4_u8, 0xa_u8, 0x77_u8, 0x98_u8])
    getter lpVtbl : IMLOperatorShapeInferrerVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorShapeInferrer*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorShapeInferrer*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorShapeInferrer*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def infer_output_shapes(this : IMLOperatorShapeInferrer*, context : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.infer_output_shapes.call(this, context)
    end

  end

  @[Extern]
  struct IMLOperatorKernelFactoryVtable
    getter query_interface : Proc(IMLOperatorKernelFactory*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorKernelFactory*, UInt32)
    getter release : Proc(IMLOperatorKernelFactory*, UInt32)
    getter create_kernel : Proc(IMLOperatorKernelFactory*, Void*, Void**, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @create_kernel)
    end
  end

  @[Extern]
  struct IMLOperatorKernelFactory
    GUID = LibC::GUID.new(0xef15ad6f_u32, 0xdc9_u16, 0x4908_u16, StaticArray[0xab_u8, 0x35_u8, 0xa5_u8, 0x75_u8, 0xa3_u8, 0xd_u8, 0xfb_u8, 0xf8_u8])
    getter lpVtbl : IMLOperatorKernelFactoryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorKernelFactory*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorKernelFactory*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorKernelFactory*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def create_kernel(this : IMLOperatorKernelFactory*, context : Void*, kernel : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.create_kernel.call(this, context, kernel)
    end

  end

  @[Extern]
  struct IMLOperatorRegistryVtable
    getter query_interface : Proc(IMLOperatorRegistry*, LibC::GUID*, Void**, Win32cr::Foundation::HRESULT)
    getter add_ref : Proc(IMLOperatorRegistry*, UInt32)
    getter release : Proc(IMLOperatorRegistry*, UInt32)
    getter register_operator_set_schema : Proc(IMLOperatorRegistry*, Win32cr::AI::MachineLearning::WinML::MLOperatorSetId*, Int32, Win32cr::AI::MachineLearning::WinML::MLOperatorSchemaDescription**, UInt32, Void*, Void*, Win32cr::Foundation::HRESULT)
    getter register_operator_kernel : Proc(IMLOperatorRegistry*, Win32cr::AI::MachineLearning::WinML::MLOperatorKernelDescription*, Void*, Void*, Win32cr::Foundation::HRESULT)
    def initialize(@query_interface, @add_ref, @release, @register_operator_set_schema, @register_operator_kernel)
    end
  end

  @[Extern]
  struct IMLOperatorRegistry
    GUID = LibC::GUID.new(0x2af9dd2d_u32, 0xb516_u16, 0x4672_u16, StaticArray[0x9a_u8, 0xb5_u8, 0x53_u8, 0xc_u8, 0x20_u8, 0x84_u8, 0x93_u8, 0xad_u8])
    getter lpVtbl : IMLOperatorRegistryVtable*
    def initialize(@lpVtbl)
    end
    def query_interface(this : IMLOperatorRegistry*, riid : LibC::GUID*, ppvObject : Void**) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.query_interface.call(this, riid, ppvObject)
    end
    def add_ref(this : IMLOperatorRegistry*) : UInt32
      @lpVtbl.try &.value.add_ref.call(this)
    end
    def release(this : IMLOperatorRegistry*) : UInt32
      @lpVtbl.try &.value.release.call(this)
    end
    def register_operator_set_schema(this : IMLOperatorRegistry*, operatorSetId : Win32cr::AI::MachineLearning::WinML::MLOperatorSetId*, baselineVersion : Int32, schema : Win32cr::AI::MachineLearning::WinML::MLOperatorSchemaDescription**, schemaCount : UInt32, typeInferrer : Void*, shapeInferrer : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_operator_set_schema.call(this, operatorSetId, baselineVersion, schema, schemaCount, typeInferrer, shapeInferrer)
    end
    def register_operator_kernel(this : IMLOperatorRegistry*, operatorKernel : Win32cr::AI::MachineLearning::WinML::MLOperatorKernelDescription*, operatorKernelFactory : Void*, shapeInferrer : Void*) : Win32cr::Foundation::HRESULT
      @lpVtbl.try &.value.register_operator_kernel.call(this, operatorKernel, operatorKernelFactory, shapeInferrer)
    end

  end

  def winMLCreateRuntime(runtime : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.WinMLCreateRuntime(runtime), "winml.dll"
    {% end %}
  end

  def mLCreateOperatorRegistry(registry : Void**) : Win32cr::Foundation::HRESULT
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.MLCreateOperatorRegistry(registry), "windows.ai.machinelearning.dll"
    {% end %}
  end

  @[Link("winml")]
  @[Link("windows.ai.machinelearning")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun WinMLCreateRuntime(runtime : Void**) : Win32cr::Foundation::HRESULT

    # :nodoc:
    fun MLCreateOperatorRegistry(registry : Void**) : Win32cr::Foundation::HRESULT

  end
  {% end %}
end