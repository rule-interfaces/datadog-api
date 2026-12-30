public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleOutputAttribute: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var address: Datadog.ApplicationSecurityWafCustomRuleOutputAttribute.Address?
        public var keyPath: [String]?
        public var transformers: [Datadog.ApplicationSecurityWafCustomRuleOutputAttribute.Transformers]?
        public var value: Datadog.ApplicationSecurityWafCustomRuleOutputAttributeValue?

        public init(
            path: String,
            address: Datadog.ApplicationSecurityWafCustomRuleOutputAttribute.Address? = nil,
            keyPath: [String]? = nil,
            transformers: [Datadog.ApplicationSecurityWafCustomRuleOutputAttribute.Transformers]? = nil,
            value: Datadog.ApplicationSecurityWafCustomRuleOutputAttributeValue? = nil
        ) {
            self.path = path
            self.address = address
            self.keyPath = keyPath
            self.transformers = transformers
            self.value = value
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleOutputAttribute.Address {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server.db.statement": .serverDbStatement
            case "server.io.fs.file": .serverIoFsFile
            case "server.io.fs.file_write": .serverIoFsFileWrite
            case "server.io.net.url": .serverIoNetUrl
            case "server.sys.shell.cmd": .serverSysShellCmd
            case "server.request.method": .serverRequestMethod
            case "server.request.uri.raw": .serverRequestUriRaw
            case "server.request.path_params": .serverRequestPathParams
            case "server.request.query": .serverRequestQuery
            case "server.request.headers": .serverRequestHeaders
            case "server.request.headers.no_cookies": .serverRequestHeadersNoCookies
            case "server.request.custom-auth": .serverRequestCustomAuth
            case "server.request.cookies": .serverRequestCookies
            case "server.request.trailers": .serverRequestTrailers
            case "server.request.body": .serverRequestBody
            case "server.request.body.filenames": .serverRequestBodyFilenames
            case "server.request.body.files_content": .serverRequestBodyFilesContent
            case "server.response.status": .serverResponseStatus
            case "server.response.headers.no_cookies": .serverResponseHeadersNoCookies
            case "server.response.trailers": .serverResponseTrailers
            case "server.response.body": .serverResponseBody
            case "server.response.body.raw": .serverResponseBodyRaw
            case "grpc.server.request.metadata": .grpcServerRequestMetadata
            case "grpc.server.request.message": .grpcServerRequestMessage
            case "grpc.server.method": .grpcServerMethod
            case "graphql.server.all_resolvers": .graphqlServerAllResolvers
            case "usr.id": .usrId
            case "http.client_ip": .httpClientIp
            case "server.llm.event": .serverLlmEvent
            case "server.llm.guard.verdict": .serverLlmGuardVerdict
            case "_dd.appsec.fp.http.header": .ddAppsecFpHttpHeader
            case "_dd.appsec.fp.http.network": .ddAppsecFpHttpNetwork
            case "_dd.appsec.fp.session": .ddAppsecFpSession
            case "_dd.appsec.fp.http.endpoint": .ddAppsecFpHttpEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverDbStatement: "server.db.statement"
        case .serverIoFsFile: "server.io.fs.file"
        case .serverIoFsFileWrite: "server.io.fs.file_write"
        case .serverIoNetUrl: "server.io.net.url"
        case .serverSysShellCmd: "server.sys.shell.cmd"
        case .serverRequestMethod: "server.request.method"
        case .serverRequestUriRaw: "server.request.uri.raw"
        case .serverRequestPathParams: "server.request.path_params"
        case .serverRequestQuery: "server.request.query"
        case .serverRequestHeaders: "server.request.headers"
        case .serverRequestHeadersNoCookies: "server.request.headers.no_cookies"
        case .serverRequestCustomAuth: "server.request.custom-auth"
        case .serverRequestCookies: "server.request.cookies"
        case .serverRequestTrailers: "server.request.trailers"
        case .serverRequestBody: "server.request.body"
        case .serverRequestBodyFilenames: "server.request.body.filenames"
        case .serverRequestBodyFilesContent: "server.request.body.files_content"
        case .serverResponseStatus: "server.response.status"
        case .serverResponseHeadersNoCookies: "server.response.headers.no_cookies"
        case .serverResponseTrailers: "server.response.trailers"
        case .serverResponseBody: "server.response.body"
        case .serverResponseBodyRaw: "server.response.body.raw"
        case .grpcServerRequestMetadata: "grpc.server.request.metadata"
        case .grpcServerRequestMessage: "grpc.server.request.message"
        case .grpcServerMethod: "grpc.server.method"
        case .graphqlServerAllResolvers: "graphql.server.all_resolvers"
        case .usrId: "usr.id"
        case .httpClientIp: "http.client_ip"
        case .serverLlmEvent: "server.llm.event"
        case .serverLlmGuardVerdict: "server.llm.guard.verdict"
        case .ddAppsecFpHttpHeader: "_dd.appsec.fp.http.header"
        case .ddAppsecFpHttpNetwork: "_dd.appsec.fp.http.network"
        case .ddAppsecFpSession: "_dd.appsec.fp.session"
        case .ddAppsecFpHttpEndpoint: "_dd.appsec.fp.http.endpoint"
        case .other(let value): value
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleOutputAttribute.Transformers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "keys_only": .keysOnly
            case "values_only": .valuesOnly
            case "lowercase": .lowercase
            case "remove_nulls": .removeNulls
            case "compress_whitespace": .compressWhitespace
            case "normalize_path": .normalizePath
            case "normalize_path_win": .normalizePathWin
            case "url_decode": .urlDecode
            case "url_decode_iis": .urlDecodeIis
            case "css_decode": .cssDecode
            case "js_decode": .jsDecode
            case "html_entity_decode": .htmlEntityDecode
            case "base64_decode": .base64Decode
            case "base64url_decode": .base64urlDecode
            case "base64_encode": .base64Encode
            case "shell_unescape": .shellUnescape
            case "url_basename": .urlBasename
            case "url_path": .urlPath
            case "url_querystring": .urlQuerystring
            case "remove_comments": .removeComments
            case "unicode_normalize": .unicodeNormalize
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keysOnly: "keys_only"
        case .valuesOnly: "values_only"
        case .lowercase: "lowercase"
        case .removeNulls: "remove_nulls"
        case .compressWhitespace: "compress_whitespace"
        case .normalizePath: "normalize_path"
        case .normalizePathWin: "normalize_path_win"
        case .urlDecode: "url_decode"
        case .urlDecodeIis: "url_decode_iis"
        case .cssDecode: "css_decode"
        case .jsDecode: "js_decode"
        case .htmlEntityDecode: "html_entity_decode"
        case .base64Decode: "base64_decode"
        case .base64urlDecode: "base64url_decode"
        case .base64Encode: "base64_encode"
        case .shellUnescape: "shell_unescape"
        case .urlBasename: "url_basename"
        case .urlPath: "url_path"
        case .urlQuerystring: "url_querystring"
        case .removeComments: "remove_comments"
        case .unicodeNormalize: "unicode_normalize"
        case .other(let value): value
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleOutputAttribute {
    public enum Address: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverDbStatement
        case serverIoFsFile
        case serverIoFsFileWrite
        case serverIoNetUrl
        case serverSysShellCmd
        case serverRequestMethod
        case serverRequestUriRaw
        case serverRequestPathParams
        case serverRequestQuery
        case serverRequestHeaders
        case serverRequestHeadersNoCookies
        case serverRequestCustomAuth
        case serverRequestCookies
        case serverRequestTrailers
        case serverRequestBody
        case serverRequestBodyFilenames
        case serverRequestBodyFilesContent
        case serverResponseStatus
        case serverResponseHeadersNoCookies
        case serverResponseTrailers
        case serverResponseBody
        case serverResponseBodyRaw
        case grpcServerRequestMetadata
        case grpcServerRequestMessage
        case grpcServerMethod
        case graphqlServerAllResolvers
        case usrId
        case httpClientIp
        case serverLlmEvent
        case serverLlmGuardVerdict
        case ddAppsecFpHttpHeader
        case ddAppsecFpHttpNetwork
        case ddAppsecFpSession
        case ddAppsecFpHttpEndpoint
        case other(String)
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleOutputAttribute {
    public enum Transformers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keysOnly
        case valuesOnly
        case lowercase
        case removeNulls
        case compressWhitespace
        case normalizePath
        case normalizePathWin
        case urlDecode
        case urlDecodeIis
        case cssDecode
        case jsDecode
        case htmlEntityDecode
        case base64Decode
        case base64urlDecode
        case base64Encode
        case shellUnescape
        case urlBasename
        case urlPath
        case urlQuerystring
        case removeComments
        case unicodeNormalize
        case other(String)
    }
}
