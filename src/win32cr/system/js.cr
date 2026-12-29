require "./diagnostics/debug/active_script.cr"
require "./../foundation.cr"
require "./variant.cr"
require "./../libc_bridge.cr"

module Win32cr::System::Js
  extend self
  alias JsMemoryAllocationCallback = Proc(Void*, Win32cr::System::Js::JsMemoryEventType, LibC::UIntPtrT, Bool)

  alias JsBeforeCollectCallback = Proc(Void*, Nil)

  alias JsBackgroundWorkItemCallback = Proc(Void*, Nil)

  # Parameter 1 is a `Win32cr::System::Js::JsBackgroundWorkItemCallback`, passed as its `pointer`.
  alias JsThreadServiceCallback = Proc(Void*, Void*, Bool)

  alias JsFinalizeCallback = Proc(Void*, Nil)

  alias JsNativeFunction = Proc(Void*, Bool, Void**, UInt16, Void*, Void*)

  JS_SOURCE_CONTEXT_NONE = 18446744073709551615_u64

  enum JsRuntimeVersion
    JsRuntimeVersion10 = 0_i32
    JsRuntimeVersion11 = 1_i32
    JsRuntimeVersionEdge = -1_i32
  end
  enum JsErrorCode : UInt32
    JsNoError = 0_u32
    JsErrorCategoryUsage = 65536_u32
    JsErrorInvalidArgument = 65537_u32
    JsErrorNullArgument = 65538_u32
    JsErrorNoCurrentContext = 65539_u32
    JsErrorInExceptionState = 65540_u32
    JsErrorNotImplemented = 65541_u32
    JsErrorWrongThread = 65542_u32
    JsErrorRuntimeInUse = 65543_u32
    JsErrorBadSerializedScript = 65544_u32
    JsErrorInDisabledState = 65545_u32
    JsErrorCannotDisableExecution = 65546_u32
    JsErrorHeapEnumInProgress = 65547_u32
    JsErrorArgumentNotObject = 65548_u32
    JsErrorInProfileCallback = 65549_u32
    JsErrorInThreadServiceCallback = 65550_u32
    JsErrorCannotSerializeDebugScript = 65551_u32
    JsErrorAlreadyDebuggingContext = 65552_u32
    JsErrorAlreadyProfilingContext = 65553_u32
    JsErrorIdleNotEnabled = 65554_u32
    JsErrorCategoryEngine = 131072_u32
    JsErrorOutOfMemory = 131073_u32
    JsErrorCategoryScript = 196608_u32
    JsErrorScriptException = 196609_u32
    JsErrorScriptCompile = 196610_u32
    JsErrorScriptTerminated = 196611_u32
    JsErrorScriptEvalDisabled = 196612_u32
    JsErrorCategoryFatal = 262144_u32
    JsErrorFatal = 262145_u32
  end
  enum JsRuntimeAttributes
    JsRuntimeAttributeNone = 0_i32
    JsRuntimeAttributeDisableBackgroundWork = 1_i32
    JsRuntimeAttributeAllowScriptInterrupt = 2_i32
    JsRuntimeAttributeEnableIdleProcessing = 4_i32
    JsRuntimeAttributeDisableNativeCodeGeneration = 8_i32
    JsRuntimeAttributeDisableEval = 16_i32
  end
  enum JsMemoryEventType
    JsMemoryAllocate = 0_i32
    JsMemoryFree = 1_i32
    JsMemoryFailure = 2_i32
  end
  enum JsValueType
    JsUndefined = 0_i32
    JsNull = 1_i32
    JsNumber = 2_i32
    JsString = 3_i32
    JsBoolean = 4_i32
    JsObject = 5_i32
    JsFunction = 6_i32
    JsError = 7_i32
    JsArray = 8_i32
  end

{% if flag?(:x86_64) || flag?(:aarch64) %}
  def jsCreateContext(runtime : Void*, debugApplication : Void*, newContext : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateContext(runtime, debugApplication, newContext), "chakra.dll"
    {% end %}
  end
{% end %}

{% if flag?(:x86_64) || flag?(:aarch64) %}
  def jsStartDebugging(debugApplication : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsStartDebugging(debugApplication), "chakra.dll"
    {% end %}
  end
{% end %}

  def jsCreateRuntime(attributes : Win32cr::System::Js::JsRuntimeAttributes, runtimeVersion : Win32cr::System::Js::JsRuntimeVersion, threadService : Win32cr::System::Js::JsThreadServiceCallback, runtime : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateRuntime(attributes, runtimeVersion, threadService, runtime), "chakra.dll"
    {% end %}
  end

  def jsCollectGarbage(runtime : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCollectGarbage(runtime), "chakra.dll"
    {% end %}
  end

  def jsDisposeRuntime(runtime : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsDisposeRuntime(runtime), "chakra.dll"
    {% end %}
  end

  def jsGetRuntimeMemoryUsage(runtime : Void*, memoryUsage : LibC::UIntPtrT*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetRuntimeMemoryUsage(runtime, memoryUsage), "chakra.dll"
    {% end %}
  end

  def jsGetRuntimeMemoryLimit(runtime : Void*, memoryLimit : LibC::UIntPtrT*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetRuntimeMemoryLimit(runtime, memoryLimit), "chakra.dll"
    {% end %}
  end

  def jsSetRuntimeMemoryLimit(runtime : Void*, memoryLimit : LibC::UIntPtrT) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsSetRuntimeMemoryLimit(runtime, memoryLimit), "chakra.dll"
    {% end %}
  end

  def jsSetRuntimeMemoryAllocationCallback(runtime : Void*, callbackState : Void*, allocationCallback : Win32cr::System::Js::JsMemoryAllocationCallback) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsSetRuntimeMemoryAllocationCallback(runtime, callbackState, allocationCallback), "chakra.dll"
    {% end %}
  end

  def jsSetRuntimeBeforeCollectCallback(runtime : Void*, callbackState : Void*, beforeCollectCallback : Win32cr::System::Js::JsBeforeCollectCallback) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsSetRuntimeBeforeCollectCallback(runtime, callbackState, beforeCollectCallback), "chakra.dll"
    {% end %}
  end

  def jsAddRef(ref : Void*, count : UInt32*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsAddRef(ref, count), "chakra.dll"
    {% end %}
  end

  def jsRelease(ref : Void*, count : UInt32*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsRelease(ref, count), "chakra.dll"
    {% end %}
  end

{% if flag?(:i386) %}
  def jsCreateContext(runtime : Void*, debugApplication : Void*, newContext : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateContext(runtime, debugApplication, newContext), "chakra.dll"
    {% end %}
  end
{% end %}

  def jsGetCurrentContext(currentContext : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetCurrentContext(currentContext), "chakra.dll"
    {% end %}
  end

  def jsSetCurrentContext(context : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsSetCurrentContext(context), "chakra.dll"
    {% end %}
  end

  def jsGetRuntime(context : Void*, runtime : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetRuntime(context, runtime), "chakra.dll"
    {% end %}
  end

{% if flag?(:i386) %}
  def jsStartDebugging(debugApplication : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsStartDebugging(debugApplication), "chakra.dll"
    {% end %}
  end
{% end %}

  def jsIdle(nextIdleTick : UInt32*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsIdle(nextIdleTick), "chakra.dll"
    {% end %}
  end

  def jsParseScript(script : Win32cr::Foundation::PWSTR, sourceContext : LibC::UIntPtrT, sourceUrl : Win32cr::Foundation::PWSTR, result : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsParseScript(script, sourceContext, sourceUrl, result), "chakra.dll"
    {% end %}
  end

  def jsRunScript(script : Win32cr::Foundation::PWSTR, sourceContext : LibC::UIntPtrT, sourceUrl : Win32cr::Foundation::PWSTR, result : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsRunScript(script, sourceContext, sourceUrl, result), "chakra.dll"
    {% end %}
  end

  def jsSerializeScript(script : Win32cr::Foundation::PWSTR, buffer : UInt8*, bufferSize : UInt32*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsSerializeScript(script, buffer, bufferSize), "chakra.dll"
    {% end %}
  end

  def jsParseSerializedScript(script : Win32cr::Foundation::PWSTR, buffer : UInt8*, sourceContext : LibC::UIntPtrT, sourceUrl : Win32cr::Foundation::PWSTR, result : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsParseSerializedScript(script, buffer, sourceContext, sourceUrl, result), "chakra.dll"
    {% end %}
  end

  def jsRunSerializedScript(script : Win32cr::Foundation::PWSTR, buffer : UInt8*, sourceContext : LibC::UIntPtrT, sourceUrl : Win32cr::Foundation::PWSTR, result : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsRunSerializedScript(script, buffer, sourceContext, sourceUrl, result), "chakra.dll"
    {% end %}
  end

  def jsGetPropertyIdFromName(name : Win32cr::Foundation::PWSTR, propertyId : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetPropertyIdFromName(name, propertyId), "chakra.dll"
    {% end %}
  end

  def jsGetPropertyNameFromId(propertyId : Void*, name : UInt16**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetPropertyNameFromId(propertyId, name), "chakra.dll"
    {% end %}
  end

  def jsGetUndefinedValue(undefinedValue : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetUndefinedValue(undefinedValue), "chakra.dll"
    {% end %}
  end

  def jsGetNullValue(nullValue : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetNullValue(nullValue), "chakra.dll"
    {% end %}
  end

  def jsGetTrueValue(trueValue : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetTrueValue(trueValue), "chakra.dll"
    {% end %}
  end

  def jsGetFalseValue(falseValue : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetFalseValue(falseValue), "chakra.dll"
    {% end %}
  end

  def jsBoolToBoolean(value : UInt8, booleanValue : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsBoolToBoolean(value, booleanValue), "chakra.dll"
    {% end %}
  end

  def jsBooleanToBool(value : Void*, boolValue : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsBooleanToBool(value, boolValue), "chakra.dll"
    {% end %}
  end

  def jsConvertValueToBoolean(value : Void*, booleanValue : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsConvertValueToBoolean(value, booleanValue), "chakra.dll"
    {% end %}
  end

  def jsGetValueType(value : Void*, type__ : Win32cr::System::Js::JsValueType*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetValueType(value, type__), "chakra.dll"
    {% end %}
  end

  def jsDoubleToNumber(doubleValue : Float64, value : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsDoubleToNumber(doubleValue, value), "chakra.dll"
    {% end %}
  end

  def jsIntToNumber(intValue : Int32, value : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsIntToNumber(intValue, value), "chakra.dll"
    {% end %}
  end

  def jsNumberToDouble(value : Void*, doubleValue : Float64*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsNumberToDouble(value, doubleValue), "chakra.dll"
    {% end %}
  end

  def jsConvertValueToNumber(value : Void*, numberValue : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsConvertValueToNumber(value, numberValue), "chakra.dll"
    {% end %}
  end

  def jsGetStringLength(stringValue : Void*, length : Int32*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetStringLength(stringValue, length), "chakra.dll"
    {% end %}
  end

  def jsPointerToString(stringValue : Win32cr::Foundation::PWSTR, stringLength : LibC::UIntPtrT, value : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsPointerToString(stringValue, stringLength, value), "chakra.dll"
    {% end %}
  end

  def jsStringToPointer(value : Void*, stringValue : UInt16**, stringLength : LibC::UIntPtrT*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsStringToPointer(value, stringValue, stringLength), "chakra.dll"
    {% end %}
  end

  def jsConvertValueToString(value : Void*, stringValue : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsConvertValueToString(value, stringValue), "chakra.dll"
    {% end %}
  end

  def jsVariantToValue(variant : Win32cr::System::Variant::VARIANT*, value : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsVariantToValue(variant, value), "chakra.dll"
    {% end %}
  end

  def jsValueToVariant(object : Void*, variant : Win32cr::System::Variant::VARIANT*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsValueToVariant(object, variant), "chakra.dll"
    {% end %}
  end

  def jsGetGlobalObject(globalObject : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetGlobalObject(globalObject), "chakra.dll"
    {% end %}
  end

  def jsCreateObject(object : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateObject(object), "chakra.dll"
    {% end %}
  end

  def jsCreateExternalObject(data : Void*, finalizeCallback : Win32cr::System::Js::JsFinalizeCallback, object : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateExternalObject(data, finalizeCallback, object), "chakra.dll"
    {% end %}
  end

  def jsConvertValueToObject(value : Void*, object : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsConvertValueToObject(value, object), "chakra.dll"
    {% end %}
  end

  def jsGetPrototype(object : Void*, prototypeObject : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetPrototype(object, prototypeObject), "chakra.dll"
    {% end %}
  end

  def jsSetPrototype(object : Void*, prototypeObject : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsSetPrototype(object, prototypeObject), "chakra.dll"
    {% end %}
  end

  def jsGetExtensionAllowed(object : Void*, value : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetExtensionAllowed(object, value), "chakra.dll"
    {% end %}
  end

  def jsPreventExtension(object : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsPreventExtension(object), "chakra.dll"
    {% end %}
  end

  def jsGetProperty(object : Void*, propertyId : Void*, value : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetProperty(object, propertyId, value), "chakra.dll"
    {% end %}
  end

  def jsGetOwnPropertyDescriptor(object : Void*, propertyId : Void*, propertyDescriptor : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetOwnPropertyDescriptor(object, propertyId, propertyDescriptor), "chakra.dll"
    {% end %}
  end

  def jsGetOwnPropertyNames(object : Void*, propertyNames : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetOwnPropertyNames(object, propertyNames), "chakra.dll"
    {% end %}
  end

  def jsSetProperty(object : Void*, propertyId : Void*, value : Void*, useStrictRules : UInt8) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsSetProperty(object, propertyId, value, useStrictRules), "chakra.dll"
    {% end %}
  end

  def jsHasProperty(object : Void*, propertyId : Void*, hasProperty : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsHasProperty(object, propertyId, hasProperty), "chakra.dll"
    {% end %}
  end

  def jsDeleteProperty(object : Void*, propertyId : Void*, useStrictRules : UInt8, result : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsDeleteProperty(object, propertyId, useStrictRules, result), "chakra.dll"
    {% end %}
  end

  def jsDefineProperty(object : Void*, propertyId : Void*, propertyDescriptor : Void*, result : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsDefineProperty(object, propertyId, propertyDescriptor, result), "chakra.dll"
    {% end %}
  end

  def jsHasIndexedProperty(object : Void*, index : Void*, result : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsHasIndexedProperty(object, index, result), "chakra.dll"
    {% end %}
  end

  def jsGetIndexedProperty(object : Void*, index : Void*, result : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetIndexedProperty(object, index, result), "chakra.dll"
    {% end %}
  end

  def jsSetIndexedProperty(object : Void*, index : Void*, value : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsSetIndexedProperty(object, index, value), "chakra.dll"
    {% end %}
  end

  def jsDeleteIndexedProperty(object : Void*, index : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsDeleteIndexedProperty(object, index), "chakra.dll"
    {% end %}
  end

  def jsEquals(object1 : Void*, object2 : Void*, result : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsEquals(object1, object2, result), "chakra.dll"
    {% end %}
  end

  def jsStrictEquals(object1 : Void*, object2 : Void*, result : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsStrictEquals(object1, object2, result), "chakra.dll"
    {% end %}
  end

  def jsHasExternalData(object : Void*, value : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsHasExternalData(object, value), "chakra.dll"
    {% end %}
  end

  def jsGetExternalData(object : Void*, externalData : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetExternalData(object, externalData), "chakra.dll"
    {% end %}
  end

  def jsSetExternalData(object : Void*, externalData : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsSetExternalData(object, externalData), "chakra.dll"
    {% end %}
  end

  def jsCreateArray(length : UInt32, result : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateArray(length, result), "chakra.dll"
    {% end %}
  end

  def jsCallFunction(function : Void*, arguments : Void**, argumentCount : UInt16, result : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCallFunction(function, arguments, argumentCount, result), "chakra.dll"
    {% end %}
  end

  def jsConstructObject(function : Void*, arguments : Void**, argumentCount : UInt16, result : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsConstructObject(function, arguments, argumentCount, result), "chakra.dll"
    {% end %}
  end

  def jsCreateFunction(nativeFunction : Win32cr::System::Js::JsNativeFunction, callbackState : Void*, function : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateFunction(nativeFunction, callbackState, function), "chakra.dll"
    {% end %}
  end

  def jsCreateError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateError(message, error), "chakra.dll"
    {% end %}
  end

  def jsCreateRangeError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateRangeError(message, error), "chakra.dll"
    {% end %}
  end

  def jsCreateReferenceError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateReferenceError(message, error), "chakra.dll"
    {% end %}
  end

  def jsCreateSyntaxError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateSyntaxError(message, error), "chakra.dll"
    {% end %}
  end

  def jsCreateTypeError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateTypeError(message, error), "chakra.dll"
    {% end %}
  end

  def jsCreateURIError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsCreateURIError(message, error), "chakra.dll"
    {% end %}
  end

  def jsHasException(hasException : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsHasException(hasException), "chakra.dll"
    {% end %}
  end

  def jsGetAndClearException(exception : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsGetAndClearException(exception), "chakra.dll"
    {% end %}
  end

  def jsSetException(exception : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsSetException(exception), "chakra.dll"
    {% end %}
  end

  def jsDisableRuntimeExecution(runtime : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsDisableRuntimeExecution(runtime), "chakra.dll"
    {% end %}
  end

  def jsEnableRuntimeExecution(runtime : Void*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsEnableRuntimeExecution(runtime), "chakra.dll"
    {% end %}
  end

  def jsIsRuntimeExecutionDisabled(runtime : Void*, isDisabled : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsIsRuntimeExecutionDisabled(runtime, isDisabled), "chakra.dll"
    {% end %}
  end

  def jsStartProfiling(callback : Void*, eventMask : Win32cr::System::Diagnostics::Debug::ActiveScript::PROFILER_EVENT_MASK, context : UInt32) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsStartProfiling(callback, eventMask, context), "chakra.dll"
    {% end %}
  end

  def jsStopProfiling(reason : Win32cr::Foundation::HRESULT) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsStopProfiling(reason), "chakra.dll"
    {% end %}
  end

  def jsEnumerateHeap(enumerator : Void**) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsEnumerateHeap(enumerator), "chakra.dll"
    {% end %}
  end

  def jsIsEnumeratingHeap(isEnumeratingHeap : Bool*) : Win32cr::System::Js::JsErrorCode
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.JsIsEnumeratingHeap(isEnumeratingHeap), "chakra.dll"
    {% end %}
  end

  @[Link("chakrart")]
  {% if !flag?(:docs) %}
  lib C
    {% if flag?(:x86_64) || flag?(:aarch64) %}
    # :nodoc:
    fun JsCreateContext(runtime : Void*, debugApplication : Void*, newContext : Void**) : Win32cr::System::Js::JsErrorCode
    {% end %}

    {% if flag?(:x86_64) || flag?(:aarch64) %}
    # :nodoc:
    fun JsStartDebugging(debugApplication : Void*) : Win32cr::System::Js::JsErrorCode
    {% end %}

    # :nodoc:
    fun JsCreateRuntime(attributes : Win32cr::System::Js::JsRuntimeAttributes, runtimeVersion : Win32cr::System::Js::JsRuntimeVersion, threadService : Win32cr::System::Js::JsThreadServiceCallback, runtime : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCollectGarbage(runtime : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsDisposeRuntime(runtime : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetRuntimeMemoryUsage(runtime : Void*, memoryUsage : LibC::UIntPtrT*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetRuntimeMemoryLimit(runtime : Void*, memoryLimit : LibC::UIntPtrT*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsSetRuntimeMemoryLimit(runtime : Void*, memoryLimit : LibC::UIntPtrT) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsSetRuntimeMemoryAllocationCallback(runtime : Void*, callbackState : Void*, allocationCallback : Win32cr::System::Js::JsMemoryAllocationCallback) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsSetRuntimeBeforeCollectCallback(runtime : Void*, callbackState : Void*, beforeCollectCallback : Win32cr::System::Js::JsBeforeCollectCallback) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsAddRef(ref : Void*, count : UInt32*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsRelease(ref : Void*, count : UInt32*) : Win32cr::System::Js::JsErrorCode

    {% if flag?(:i386) %}
    # :nodoc:
    fun JsCreateContext(runtime : Void*, debugApplication : Void*, newContext : Void**) : Win32cr::System::Js::JsErrorCode
    {% end %}

    # :nodoc:
    fun JsGetCurrentContext(currentContext : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsSetCurrentContext(context : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetRuntime(context : Void*, runtime : Void**) : Win32cr::System::Js::JsErrorCode

    {% if flag?(:i386) %}
    # :nodoc:
    fun JsStartDebugging(debugApplication : Void*) : Win32cr::System::Js::JsErrorCode
    {% end %}

    # :nodoc:
    fun JsIdle(nextIdleTick : UInt32*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsParseScript(script : Win32cr::Foundation::PWSTR, sourceContext : LibC::UIntPtrT, sourceUrl : Win32cr::Foundation::PWSTR, result : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsRunScript(script : Win32cr::Foundation::PWSTR, sourceContext : LibC::UIntPtrT, sourceUrl : Win32cr::Foundation::PWSTR, result : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsSerializeScript(script : Win32cr::Foundation::PWSTR, buffer : UInt8*, bufferSize : UInt32*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsParseSerializedScript(script : Win32cr::Foundation::PWSTR, buffer : UInt8*, sourceContext : LibC::UIntPtrT, sourceUrl : Win32cr::Foundation::PWSTR, result : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsRunSerializedScript(script : Win32cr::Foundation::PWSTR, buffer : UInt8*, sourceContext : LibC::UIntPtrT, sourceUrl : Win32cr::Foundation::PWSTR, result : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetPropertyIdFromName(name : Win32cr::Foundation::PWSTR, propertyId : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetPropertyNameFromId(propertyId : Void*, name : UInt16**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetUndefinedValue(undefinedValue : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetNullValue(nullValue : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetTrueValue(trueValue : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetFalseValue(falseValue : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsBoolToBoolean(value : UInt8, booleanValue : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsBooleanToBool(value : Void*, boolValue : Bool*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsConvertValueToBoolean(value : Void*, booleanValue : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetValueType(value : Void*, type__ : Win32cr::System::Js::JsValueType*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsDoubleToNumber(doubleValue : Float64, value : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsIntToNumber(intValue : Int32, value : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsNumberToDouble(value : Void*, doubleValue : Float64*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsConvertValueToNumber(value : Void*, numberValue : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetStringLength(stringValue : Void*, length : Int32*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsPointerToString(stringValue : Win32cr::Foundation::PWSTR, stringLength : LibC::UIntPtrT, value : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsStringToPointer(value : Void*, stringValue : UInt16**, stringLength : LibC::UIntPtrT*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsConvertValueToString(value : Void*, stringValue : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsVariantToValue(variant : Win32cr::System::Variant::VARIANT*, value : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsValueToVariant(object : Void*, variant : Win32cr::System::Variant::VARIANT*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetGlobalObject(globalObject : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCreateObject(object : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCreateExternalObject(data : Void*, finalizeCallback : Win32cr::System::Js::JsFinalizeCallback, object : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsConvertValueToObject(value : Void*, object : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetPrototype(object : Void*, prototypeObject : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsSetPrototype(object : Void*, prototypeObject : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetExtensionAllowed(object : Void*, value : Bool*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsPreventExtension(object : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetProperty(object : Void*, propertyId : Void*, value : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetOwnPropertyDescriptor(object : Void*, propertyId : Void*, propertyDescriptor : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetOwnPropertyNames(object : Void*, propertyNames : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsSetProperty(object : Void*, propertyId : Void*, value : Void*, useStrictRules : UInt8) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsHasProperty(object : Void*, propertyId : Void*, hasProperty : Bool*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsDeleteProperty(object : Void*, propertyId : Void*, useStrictRules : UInt8, result : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsDefineProperty(object : Void*, propertyId : Void*, propertyDescriptor : Void*, result : Bool*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsHasIndexedProperty(object : Void*, index : Void*, result : Bool*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetIndexedProperty(object : Void*, index : Void*, result : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsSetIndexedProperty(object : Void*, index : Void*, value : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsDeleteIndexedProperty(object : Void*, index : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsEquals(object1 : Void*, object2 : Void*, result : Bool*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsStrictEquals(object1 : Void*, object2 : Void*, result : Bool*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsHasExternalData(object : Void*, value : Bool*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetExternalData(object : Void*, externalData : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsSetExternalData(object : Void*, externalData : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCreateArray(length : UInt32, result : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCallFunction(function : Void*, arguments : Void**, argumentCount : UInt16, result : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsConstructObject(function : Void*, arguments : Void**, argumentCount : UInt16, result : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCreateFunction(nativeFunction : Win32cr::System::Js::JsNativeFunction, callbackState : Void*, function : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCreateError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCreateRangeError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCreateReferenceError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCreateSyntaxError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCreateTypeError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsCreateURIError(message : Void*, error : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsHasException(hasException : Bool*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsGetAndClearException(exception : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsSetException(exception : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsDisableRuntimeExecution(runtime : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsEnableRuntimeExecution(runtime : Void*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsIsRuntimeExecutionDisabled(runtime : Void*, isDisabled : Bool*) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsStartProfiling(callback : Void*, eventMask : Win32cr::System::Diagnostics::Debug::ActiveScript::PROFILER_EVENT_MASK, context : UInt32) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsStopProfiling(reason : Win32cr::Foundation::HRESULT) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsEnumerateHeap(enumerator : Void**) : Win32cr::System::Js::JsErrorCode

    # :nodoc:
    fun JsIsEnumeratingHeap(isEnumeratingHeap : Bool*) : Win32cr::System::Js::JsErrorCode

  end
  {% end %}
end