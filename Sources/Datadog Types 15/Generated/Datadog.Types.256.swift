public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultRequestInfo: Hashable, Sendable, JSON.Coded {
        public var allowInsecure: Bool?
        public var body: String?
        public var callType: String?
        public var destinationService: String?
        public var dnsServer: String?
        public var dnsServerPort: Int64?
        public var e2eQueries: Int64?
        public var files: [Datadog.SyntheticsTestResultFileRef]?
        public var headers: JSON?
        public var host: String?
        public var maxTtl: Int64?
        public var message: String?
        public var method: String?
        public var noSavingResponseBody: Bool?
        public var port: JSON?
        public var service: String?
        public var sourceService: String?
        public var timeout: Int64?
        public var toolName: String?
        public var tracerouteQueries: Int64?
        public var url: String?

        public init(
            allowInsecure: Bool? = nil,
            body: String? = nil,
            callType: String? = nil,
            destinationService: String? = nil,
            dnsServer: String? = nil,
            dnsServerPort: Int64? = nil,
            e2eQueries: Int64? = nil,
            files: [Datadog.SyntheticsTestResultFileRef]? = nil,
            headers: JSON? = nil,
            host: String? = nil,
            maxTtl: Int64? = nil,
            message: String? = nil,
            method: String? = nil,
            noSavingResponseBody: Bool? = nil,
            port: JSON? = nil,
            service: String? = nil,
            sourceService: String? = nil,
            timeout: Int64? = nil,
            toolName: String? = nil,
            tracerouteQueries: Int64? = nil,
            url: String? = nil
        ) {
            self.allowInsecure = allowInsecure
            self.body = body
            self.callType = callType
            self.destinationService = destinationService
            self.dnsServer = dnsServer
            self.dnsServerPort = dnsServerPort
            self.e2eQueries = e2eQueries
            self.files = files
            self.headers = headers
            self.host = host
            self.maxTtl = maxTtl
            self.message = message
            self.method = method
            self.noSavingResponseBody = noSavingResponseBody
            self.port = port
            self.service = service
            self.sourceService = sourceService
            self.timeout = timeout
            self.toolName = toolName
            self.tracerouteQueries = tracerouteQueries
            self.url = url
        }
    }
}
