public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultResponseInfo: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var bodyCompressed: String?
        public var bodyHashes: String?
        public var bodySize: Int64?
        public var cacheHeaders: [String: String]?
        public var cdn: Datadog.SyntheticsTestResultCdnProviderInfo?
        public var close: Datadog.SyntheticsTestResultWebSocketClose?
        public var compressedMessage: String?
        public var headers: JSON?
        public var healthcheck: Datadog.SyntheticsTestResultHealthCheck?
        public var httpVersion: String?
        public var isBodyTruncated: Bool?
        public var isMessageTruncated: Bool?
        public var message: String?
        public var metadata: [String: String]?
        public var records: [Datadog.SyntheticsTestResultDnsRecord]?
        public var redirects: [Datadog.SyntheticsTestResultRedirect]?
        public var statusCode: Int64?

        public init(
            body: String? = nil,
            bodyCompressed: String? = nil,
            bodyHashes: String? = nil,
            bodySize: Int64? = nil,
            cacheHeaders: [String: String]? = nil,
            cdn: Datadog.SyntheticsTestResultCdnProviderInfo? = nil,
            close: Datadog.SyntheticsTestResultWebSocketClose? = nil,
            compressedMessage: String? = nil,
            headers: JSON? = nil,
            healthcheck: Datadog.SyntheticsTestResultHealthCheck? = nil,
            httpVersion: String? = nil,
            isBodyTruncated: Bool? = nil,
            isMessageTruncated: Bool? = nil,
            message: String? = nil,
            metadata: [String: String]? = nil,
            records: [Datadog.SyntheticsTestResultDnsRecord]? = nil,
            redirects: [Datadog.SyntheticsTestResultRedirect]? = nil,
            statusCode: Int64? = nil
        ) {
            self.body = body
            self.bodyCompressed = bodyCompressed
            self.bodyHashes = bodyHashes
            self.bodySize = bodySize
            self.cacheHeaders = cacheHeaders
            self.cdn = cdn
            self.close = close
            self.compressedMessage = compressedMessage
            self.headers = headers
            self.healthcheck = healthcheck
            self.httpVersion = httpVersion
            self.isBodyTruncated = isBodyTruncated
            self.isMessageTruncated = isMessageTruncated
            self.message = message
            self.metadata = metadata
            self.records = records
            self.redirects = redirects
            self.statusCode = statusCode
        }
    }
}
