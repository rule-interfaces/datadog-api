import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestRequest: Hashable, Sendable, JSON.Coded {
        public var allowInsecure: Bool?
        @Named("basicAuth")
        public var basicAuth: Datadog.SyntheticsBasicAuth?
        public var body: String?
        @Named("bodyType")
        public var bodyType: Datadog.SyntheticsTestRequest.BodyType?
        @Named("callType")
        public var callType: Datadog.SyntheticsTestRequest.CallType?
        public var certificate: Datadog.SyntheticsTestRequestCertificate?
        @Named("certificateDomains")
        public var certificateDomains: [String]?
        @Named("checkCertificateRevocation")
        public var checkCertificateRevocation: Bool?
        @Named("compressedJsonDescriptor")
        public var compressedJsonDescriptor: String?
        @Named("compressedProtoFile")
        public var compressedProtoFile: String?
        @Named("disableAiaIntermediateFetching")
        public var disableAiaIntermediateFetching: Bool?
        @Named("dnsServer")
        public var dnsServer: String?
        @Named("dnsServerPort")
        public var dnsServerPort: Datadog.SyntheticsTestRequestDNSServerPort?
        public var files: [Datadog.SyntheticsTestRequestBodyFile]?
        public var followRedirects: Bool?
        public var form: [String: String]?
        public var headers: [String: String]?
        public var host: String?
        @Named("httpVersion")
        public var httpVersion: Datadog.SyntheticsTestRequest.HttpVersion?
        public var ignoreCertificateValidation: Bool?
        @Named("isMessageBase64Encoded")
        public var isMessageBase64Encoded: Bool?
        @Named("mcpProtocolVersion")
        public var mcpProtocolVersion: String?
        public var message: String?
        public var metadata: [String: String]?
        public var method: String?
        @Named("noSavingResponseBody")
        public var noSavingResponseBody: Bool?
        @Named("numberOfPackets")
        public var numberOfPackets: Int32?
        @Named("persistCookies")
        public var persistCookies: Bool?
        public var port: Datadog.SyntheticsTestRequestPort?
        public var proxy: Datadog.SyntheticsTestRequestProxy?
        public var query: JSON?
        public var servername: String?
        public var service: String?
        @Named("shouldTrackHops")
        public var shouldTrackHops: Bool?
        public var timeout: Double?
        @Named("toolArgs")
        public var toolArgs: JSON?
        @Named("toolName")
        public var toolName: String?
        public var url: String?

        @inline(never)
        public init(
            allowInsecure: Bool? = nil,
            basicAuth: Datadog.SyntheticsBasicAuth? = nil,
            body: String? = nil,
            bodyType: Datadog.SyntheticsTestRequest.BodyType? = nil,
            callType: Datadog.SyntheticsTestRequest.CallType? = nil,
            certificate: Datadog.SyntheticsTestRequestCertificate? = nil,
            certificateDomains: [String]? = nil,
            checkCertificateRevocation: Bool? = nil,
            compressedJsonDescriptor: String? = nil,
            compressedProtoFile: String? = nil,
            disableAiaIntermediateFetching: Bool? = nil,
            dnsServer: String? = nil,
            dnsServerPort: Datadog.SyntheticsTestRequestDNSServerPort? = nil,
            files: [Datadog.SyntheticsTestRequestBodyFile]? = nil,
            followRedirects: Bool? = nil,
            form: [String: String]? = nil,
            headers: [String: String]? = nil,
            host: String? = nil,
            httpVersion: Datadog.SyntheticsTestRequest.HttpVersion? = nil,
            ignoreCertificateValidation: Bool? = nil,
            isMessageBase64Encoded: Bool? = nil,
            mcpProtocolVersion: String? = nil,
            message: String? = nil,
            metadata: [String: String]? = nil,
            method: String? = nil,
            noSavingResponseBody: Bool? = nil,
            numberOfPackets: Int32? = nil,
            persistCookies: Bool? = nil,
            port: Datadog.SyntheticsTestRequestPort? = nil,
            proxy: Datadog.SyntheticsTestRequestProxy? = nil,
            query: JSON? = nil,
            servername: String? = nil,
            service: String? = nil,
            shouldTrackHops: Bool? = nil,
            timeout: Double? = nil,
            toolArgs: JSON? = nil,
            toolName: String? = nil,
            url: String? = nil
        ) {
            self.allowInsecure = allowInsecure
            self.basicAuth = basicAuth
            self.body = body
            self.bodyType = bodyType
            self.callType = callType
            self.certificate = certificate
            self.certificateDomains = certificateDomains
            self.checkCertificateRevocation = checkCertificateRevocation
            self.compressedJsonDescriptor = compressedJsonDescriptor
            self.compressedProtoFile = compressedProtoFile
            self.disableAiaIntermediateFetching = disableAiaIntermediateFetching
            self.dnsServer = dnsServer
            self.dnsServerPort = dnsServerPort
            self.files = files
            self.followRedirects = followRedirects
            self.form = form
            self.headers = headers
            self.host = host
            self.httpVersion = httpVersion
            self.ignoreCertificateValidation = ignoreCertificateValidation
            self.isMessageBase64Encoded = isMessageBase64Encoded
            self.mcpProtocolVersion = mcpProtocolVersion
            self.message = message
            self.metadata = metadata
            self.method = method
            self.noSavingResponseBody = noSavingResponseBody
            self.numberOfPackets = numberOfPackets
            self.persistCookies = persistCookies
            self.port = port
            self.proxy = proxy
            self.query = query
            self.servername = servername
            self.service = service
            self.shouldTrackHops = shouldTrackHops
            self.timeout = timeout
            self.toolArgs = toolArgs
            self.toolName = toolName
            self.url = url
        }
    }
}

extension Datadog.SyntheticsTestRequest.BodyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text/plain": .textPlain
            case "application/json": .applicationJson
            case "text/xml": .textXml
            case "text/html": .textHtml
            case "application/x-www-form-urlencoded": .applicationXWwwFormUrlencoded
            case "graphql": .graphql
            case "application/octet-stream": .applicationOctetStream
            case "multipart/form-data": .multipartFormData
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textPlain: "text/plain"
        case .applicationJson: "application/json"
        case .textXml: "text/xml"
        case .textHtml: "text/html"
        case .applicationXWwwFormUrlencoded: "application/x-www-form-urlencoded"
        case .graphql: "graphql"
        case .applicationOctetStream: "application/octet-stream"
        case .multipartFormData: "multipart/form-data"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestRequest.CallType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "healthcheck": .healthcheck
            case "unary": .unary
            case "init": .`init`
            case "tool_list": .toolList
            case "tool_call": .toolCall
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .healthcheck: "healthcheck"
        case .unary: "unary"
        case .`init`: "init"
        case .toolList: "tool_list"
        case .toolCall: "tool_call"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestRequest.HttpVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http1": .http1
            case "http2": .http2
            case "any": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http1: "http1"
        case .http2: "http2"
        case .any: "any"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestRequest {
    public enum BodyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textPlain
        case applicationJson
        case textXml
        case textHtml
        case applicationXWwwFormUrlencoded
        case graphql
        case applicationOctetStream
        case multipartFormData
        case other(String)
    }
}

extension Datadog.SyntheticsTestRequest {
    public enum CallType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case healthcheck
        case unary
        case `init`
        case toolList
        case toolCall
        case other(String)
    }
}

extension Datadog.SyntheticsTestRequest {
    public enum HttpVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http1
        case http2
        case any
        case other(String)
    }
}
