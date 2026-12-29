require "./../../foundation.cr"
require "./../cryptography.cr"
require "./catalog.cr"
require "./../../libc_bridge.cr"

module Win32cr::Security::Cryptography::Sip
  extend self
  alias Pcryptsipgetsigneddatamsg = Proc(Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, UInt32*, UInt32, UInt32*, UInt8*, Win32cr::Foundation::BOOL)

  alias Pcryptsipputsigneddatamsg = Proc(Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, UInt32, UInt32*, UInt32, UInt8*, Win32cr::Foundation::BOOL)

  alias Pcryptsipcreateindirectdata = Proc(Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, UInt32*, Win32cr::Security::Cryptography::Sip::SIP_INDIRECT_DATA*, Win32cr::Foundation::BOOL)

  alias Pcryptsipverifyindirectdata = Proc(Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, Win32cr::Security::Cryptography::Sip::SIP_INDIRECT_DATA*, Win32cr::Foundation::BOOL)

  alias Pcryptsipremovesigneddatamsg = Proc(Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, UInt32, Win32cr::Foundation::BOOL)

  alias Pfnisfilesupported = Proc(Win32cr::Foundation::HANDLE, LibC::GUID*, Win32cr::Foundation::BOOL)

  alias Pfnisfilesupportedname = Proc(Win32cr::Foundation::PWSTR, LibC::GUID*, Win32cr::Foundation::BOOL)

  alias Pcryptsipgetcaps = Proc(Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, Win32cr::Security::Cryptography::Sip::SIP_CAP_SET_V3*, Win32cr::Foundation::BOOL)

  alias Pcryptsipgetsealeddigest = Proc(Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, UInt8*, UInt32, UInt8*, UInt32*, Win32cr::Foundation::BOOL)

  MSSIP_FLAGS_PROHIBIT_RESIZE_ON_CREATE = 65536_u32
  MSSIP_FLAGS_USE_CATALOG = 131072_u32
  MSSIP_FLAGS_MULTI_HASH = 262144_u32
  SPC_RELAXED_PE_MARKER_CHECK = 2048_u32
  SPC_MARKER_CHECK_SKIP_SIP_INDIRECT_DATA_FLAG = 1_u32
  SPC_MARKER_CHECK_CURRENTLY_SUPPORTED_FLAGS = 1_u32
  MSSIP_ADDINFO_NONE = 0_u32
  MSSIP_ADDINFO_FLAT = 1_u32
  MSSIP_ADDINFO_CATMEMBER = 2_u32
  MSSIP_ADDINFO_BLOB = 3_u32
  MSSIP_ADDINFO_DETACHEDSIG = 4_u32
  MSSIP_ADDINFO_NONMSSIP = 500_u32
  SIP_CAP_SET_VERSION_2 = 2_u32
  SIP_CAP_SET_VERSION_3 = 3_u32
  SIP_CAP_SET_CUR_VER = 3_u32
  SIP_CAP_FLAG_SEALING = 1_u32
  SIP_MAX_MAGIC_NUMBER = 4_u32


  @[Extern]
  struct SIP_SUBJECTINFO
    property cbSize : UInt32
    property pgSubjectType : LibC::GUID*
    property hFile : Win32cr::Foundation::HANDLE
    property pwsFileName : Win32cr::Foundation::PWSTR
    property pwsDisplayName : Win32cr::Foundation::PWSTR
    property dwReserved1 : UInt32
    property dwIntVersion : UInt32
    property hProv : LibC::UIntPtrT
    property digest_algorithm : Win32cr::Security::Cryptography::CRYPT_ALGORITHM_IDENTIFIER
    property dwFlags : UInt32
    property dwEncodingType : UInt32
    property dwReserved2 : UInt32
    property fdwCAPISettings : UInt32
    property fdwSecuritySettings : UInt32
    property dwIndex : UInt32
    property dwUnionChoice : UInt32
    property anonymous : Anonymous_e__Union_
    property pClientData : Void*

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property psFlat : Win32cr::Security::Cryptography::Sip::MS_ADDINFO_FLAT*
    property psCatMember : Win32cr::Security::Cryptography::Catalog::MS_ADDINFO_CATALOGMEMBER*
    property psBlob : Win32cr::Security::Cryptography::Sip::MS_ADDINFO_BLOB*
    property psDetachedSig : Win32cr::Security::Cryptography::Sip::MS_ADDINFO_DETACHEDSIG*
    def initialize(@psFlat : Win32cr::Security::Cryptography::Sip::MS_ADDINFO_FLAT*, @psCatMember : Win32cr::Security::Cryptography::Catalog::MS_ADDINFO_CATALOGMEMBER*, @psBlob : Win32cr::Security::Cryptography::Sip::MS_ADDINFO_BLOB*, @psDetachedSig : Win32cr::Security::Cryptography::Sip::MS_ADDINFO_DETACHEDSIG*)
    end
    end

    def initialize(@cbSize : UInt32, @pgSubjectType : LibC::GUID*, @hFile : Win32cr::Foundation::HANDLE, @pwsFileName : Win32cr::Foundation::PWSTR, @pwsDisplayName : Win32cr::Foundation::PWSTR, @dwReserved1 : UInt32, @dwIntVersion : UInt32, @hProv : LibC::UIntPtrT, @digest_algorithm : Win32cr::Security::Cryptography::CRYPT_ALGORITHM_IDENTIFIER, @dwFlags : UInt32, @dwEncodingType : UInt32, @dwReserved2 : UInt32, @fdwCAPISettings : UInt32, @fdwSecuritySettings : UInt32, @dwIndex : UInt32, @dwUnionChoice : UInt32, @anonymous : Anonymous_e__Union_, @pClientData : Void*)
    end
  end

  @[Extern]
  struct MS_ADDINFO_FLAT
    property cbStruct : UInt32
    property pIndirectData : Win32cr::Security::Cryptography::Sip::SIP_INDIRECT_DATA*
    def initialize(@cbStruct : UInt32, @pIndirectData : Win32cr::Security::Cryptography::Sip::SIP_INDIRECT_DATA*)
    end
  end

  @[Extern]
  struct MS_ADDINFO_BLOB
    property cbStruct : UInt32
    property cbMemObject : UInt32
    property pbMemObject : UInt8*
    property cbMemSignedMsg : UInt32
    property pbMemSignedMsg : UInt8*
    def initialize(@cbStruct : UInt32, @cbMemObject : UInt32, @pbMemObject : UInt8*, @cbMemSignedMsg : UInt32, @pbMemSignedMsg : UInt8*)
    end
  end

  @[Extern]
  struct MS_ADDINFO_DETACHEDSIG
    property cbStruct : UInt32
    property hSignatureFile : Win32cr::Foundation::HANDLE
    property cbSignatureObject : UInt32
    property pbSignatureObject : UInt8*
    def initialize(@cbStruct : UInt32, @hSignatureFile : Win32cr::Foundation::HANDLE, @cbSignatureObject : UInt32, @pbSignatureObject : UInt8*)
    end
  end

  @[Extern]
  struct SIP_CAP_SET_V2
    property cbSize : UInt32
    property dwVersion : UInt32
    property isMultiSign : Win32cr::Foundation::BOOL
    property dwReserved : UInt32
    def initialize(@cbSize : UInt32, @dwVersion : UInt32, @isMultiSign : Win32cr::Foundation::BOOL, @dwReserved : UInt32)
    end
  end

  @[Extern]
  struct SIP_CAP_SET_V3
    property cbSize : UInt32
    property dwVersion : UInt32
    property isMultiSign : Win32cr::Foundation::BOOL
    property anonymous : Anonymous_e__Union_

    # Nested Type Anonymous_e__Union_
    @[Extern(union: true)]
    struct Anonymous_e__Union_
    property dwFlags : UInt32
    property dwReserved : UInt32
    def initialize(@dwFlags : UInt32, @dwReserved : UInt32)
    end
    end

    def initialize(@cbSize : UInt32, @dwVersion : UInt32, @isMultiSign : Win32cr::Foundation::BOOL, @anonymous : Anonymous_e__Union_)
    end
  end

  @[Extern]
  struct SIP_INDIRECT_DATA
    property data : Win32cr::Security::Cryptography::CRYPT_ATTRIBUTE_TYPE_VALUE
    property digest_algorithm : Win32cr::Security::Cryptography::CRYPT_ALGORITHM_IDENTIFIER
    property digest : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB
    def initialize(@data : Win32cr::Security::Cryptography::CRYPT_ATTRIBUTE_TYPE_VALUE, @digest_algorithm : Win32cr::Security::Cryptography::CRYPT_ALGORITHM_IDENTIFIER, @digest : Win32cr::Security::Cryptography::CRYPT_INTEGER_BLOB)
    end
  end

  @[Extern]
  struct SIP_DISPATCH_INFO
    property cbSize : UInt32
    property hSIP : Win32cr::Foundation::HANDLE
    property pfGet : Win32cr::Security::Cryptography::Sip::Pcryptsipgetsigneddatamsg
    property pfPut : Win32cr::Security::Cryptography::Sip::Pcryptsipputsigneddatamsg
    property pfCreate : Win32cr::Security::Cryptography::Sip::Pcryptsipcreateindirectdata
    property pfVerify : Win32cr::Security::Cryptography::Sip::Pcryptsipverifyindirectdata
    property pfRemove : Win32cr::Security::Cryptography::Sip::Pcryptsipremovesigneddatamsg
    def initialize(@cbSize : UInt32, @hSIP : Win32cr::Foundation::HANDLE, @pfGet : Win32cr::Security::Cryptography::Sip::Pcryptsipgetsigneddatamsg, @pfPut : Win32cr::Security::Cryptography::Sip::Pcryptsipputsigneddatamsg, @pfCreate : Win32cr::Security::Cryptography::Sip::Pcryptsipcreateindirectdata, @pfVerify : Win32cr::Security::Cryptography::Sip::Pcryptsipverifyindirectdata, @pfRemove : Win32cr::Security::Cryptography::Sip::Pcryptsipremovesigneddatamsg)
    end
  end

  @[Extern]
  struct SIP_ADD_NEWPROVIDER
    property cbStruct : UInt32
    property pgSubject : LibC::GUID*
    property pwszDLLFileName : Win32cr::Foundation::PWSTR
    property pwszMagicNumber : Win32cr::Foundation::PWSTR
    property pwszIsFunctionName : Win32cr::Foundation::PWSTR
    property pwszGetFuncName : Win32cr::Foundation::PWSTR
    property pwszPutFuncName : Win32cr::Foundation::PWSTR
    property pwszCreateFuncName : Win32cr::Foundation::PWSTR
    property pwszVerifyFuncName : Win32cr::Foundation::PWSTR
    property pwszRemoveFuncName : Win32cr::Foundation::PWSTR
    property pwszIsFunctionNameFmt2 : Win32cr::Foundation::PWSTR
    property pwszGetCapFuncName : Win32cr::Foundation::PWSTR
    def initialize(@cbStruct : UInt32, @pgSubject : LibC::GUID*, @pwszDLLFileName : Win32cr::Foundation::PWSTR, @pwszMagicNumber : Win32cr::Foundation::PWSTR, @pwszIsFunctionName : Win32cr::Foundation::PWSTR, @pwszGetFuncName : Win32cr::Foundation::PWSTR, @pwszPutFuncName : Win32cr::Foundation::PWSTR, @pwszCreateFuncName : Win32cr::Foundation::PWSTR, @pwszVerifyFuncName : Win32cr::Foundation::PWSTR, @pwszRemoveFuncName : Win32cr::Foundation::PWSTR, @pwszIsFunctionNameFmt2 : Win32cr::Foundation::PWSTR, @pwszGetCapFuncName : Win32cr::Foundation::PWSTR)
    end
  end

  def cryptSIPGetSignedDataMsg(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, pdwEncodingType : Win32cr::Security::Cryptography::CERT_QUERY_ENCODING_TYPE*, dwIndex : UInt32, pcbSignedDataMsg : UInt32*, pbSignedDataMsg : UInt8*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPGetSignedDataMsg(pSubjectInfo, pdwEncodingType, dwIndex, pcbSignedDataMsg, pbSignedDataMsg), "wintrust.dll"
    {% end %}
  end

  def cryptSIPPutSignedDataMsg(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, dwEncodingType : Win32cr::Security::Cryptography::CERT_QUERY_ENCODING_TYPE, pdwIndex : UInt32*, cbSignedDataMsg : UInt32, pbSignedDataMsg : UInt8*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPPutSignedDataMsg(pSubjectInfo, dwEncodingType, pdwIndex, cbSignedDataMsg, pbSignedDataMsg), "wintrust.dll"
    {% end %}
  end

  def cryptSIPCreateIndirectData(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, pcbIndirectData : UInt32*, pIndirectData : Win32cr::Security::Cryptography::Sip::SIP_INDIRECT_DATA*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPCreateIndirectData(pSubjectInfo, pcbIndirectData, pIndirectData), "wintrust.dll"
    {% end %}
  end

  def cryptSIPVerifyIndirectData(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, pIndirectData : Win32cr::Security::Cryptography::Sip::SIP_INDIRECT_DATA*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPVerifyIndirectData(pSubjectInfo, pIndirectData), "wintrust.dll"
    {% end %}
  end

  def cryptSIPRemoveSignedDataMsg(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, dwIndex : UInt32) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPRemoveSignedDataMsg(pSubjectInfo, dwIndex), "wintrust.dll"
    {% end %}
  end

  def cryptSIPLoad(pgSubject : LibC::GUID*, dwFlags : UInt32, pSipDispatch : Win32cr::Security::Cryptography::Sip::SIP_DISPATCH_INFO*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPLoad(pgSubject, dwFlags, pSipDispatch), "crypt32.dll"
    {% end %}
  end

  def cryptSIPRetrieveSubjectGuid(file_name : Win32cr::Foundation::PWSTR, hFileIn : Win32cr::Foundation::HANDLE, pgSubject : LibC::GUID*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPRetrieveSubjectGuid(file_name, hFileIn, pgSubject), "crypt32.dll"
    {% end %}
  end

  def cryptSIPRetrieveSubjectGuidForCatalogFile(file_name : Win32cr::Foundation::PWSTR, hFileIn : Win32cr::Foundation::HANDLE, pgSubject : LibC::GUID*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPRetrieveSubjectGuidForCatalogFile(file_name, hFileIn, pgSubject), "crypt32.dll"
    {% end %}
  end

  def cryptSIPAddProvider(psNewProv : Win32cr::Security::Cryptography::Sip::SIP_ADD_NEWPROVIDER*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPAddProvider(psNewProv), "crypt32.dll"
    {% end %}
  end

  def cryptSIPRemoveProvider(pgProv : LibC::GUID*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPRemoveProvider(pgProv), "crypt32.dll"
    {% end %}
  end

  def cryptSIPGetCaps(pSubjInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, pCaps : Win32cr::Security::Cryptography::Sip::SIP_CAP_SET_V3*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPGetCaps(pSubjInfo, pCaps), "wintrust.dll"
    {% end %}
  end

  def cryptSIPGetSealedDigest(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, pSig : UInt8*, dwSig : UInt32, pbDigest : UInt8*, pcbDigest : UInt32*) : Win32cr::Foundation::BOOL
    {% if !flag?(:docs) %}
    Win32cr::LibCBridge.call C.CryptSIPGetSealedDigest(pSubjectInfo, pSig, dwSig, pbDigest, pcbDigest), "wintrust.dll"
    {% end %}
  end

  @[Link("wintrust")]
  @[Link("crypt32")]
  {% if !flag?(:docs) %}
  lib C
    # :nodoc:
    fun CryptSIPGetSignedDataMsg(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, pdwEncodingType : Win32cr::Security::Cryptography::CERT_QUERY_ENCODING_TYPE*, dwIndex : UInt32, pcbSignedDataMsg : UInt32*, pbSignedDataMsg : UInt8*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPPutSignedDataMsg(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, dwEncodingType : Win32cr::Security::Cryptography::CERT_QUERY_ENCODING_TYPE, pdwIndex : UInt32*, cbSignedDataMsg : UInt32, pbSignedDataMsg : UInt8*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPCreateIndirectData(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, pcbIndirectData : UInt32*, pIndirectData : Win32cr::Security::Cryptography::Sip::SIP_INDIRECT_DATA*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPVerifyIndirectData(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, pIndirectData : Win32cr::Security::Cryptography::Sip::SIP_INDIRECT_DATA*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPRemoveSignedDataMsg(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, dwIndex : UInt32) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPLoad(pgSubject : LibC::GUID*, dwFlags : UInt32, pSipDispatch : Win32cr::Security::Cryptography::Sip::SIP_DISPATCH_INFO*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPRetrieveSubjectGuid(file_name : Win32cr::Foundation::PWSTR, hFileIn : Win32cr::Foundation::HANDLE, pgSubject : LibC::GUID*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPRetrieveSubjectGuidForCatalogFile(file_name : Win32cr::Foundation::PWSTR, hFileIn : Win32cr::Foundation::HANDLE, pgSubject : LibC::GUID*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPAddProvider(psNewProv : Win32cr::Security::Cryptography::Sip::SIP_ADD_NEWPROVIDER*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPRemoveProvider(pgProv : LibC::GUID*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPGetCaps(pSubjInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, pCaps : Win32cr::Security::Cryptography::Sip::SIP_CAP_SET_V3*) : Win32cr::Foundation::BOOL

    # :nodoc:
    fun CryptSIPGetSealedDigest(pSubjectInfo : Win32cr::Security::Cryptography::Sip::SIP_SUBJECTINFO*, pSig : UInt8*, dwSig : UInt32, pbDigest : UInt8*, pcbDigest : UInt32*) : Win32cr::Foundation::BOOL

  end
  {% end %}
end