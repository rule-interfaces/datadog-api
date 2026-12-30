import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsCITest: Hashable, Sendable, JSON.Coded {
        public var publicId: String
        @Named("allowInsecureCertificates")
        public var allowInsecureCertificates: Bool?
        @Named("basicAuth")
        public var basicAuth: Datadog.SyntheticsBasicAuth?
        public var body: String?
        @Named("bodyType")
        public var bodyType: String?
        public var cookies: String?
        @Named("deviceIds")
        public var deviceIds: [String]?
        @Named("followRedirects")
        public var followRedirects: Bool?
        public var headers: [String: String]?
        public var locations: [String]?
        public var metadata: Datadog.SyntheticsCIBatchMetadata?
        public var retry: Datadog.SyntheticsTestOptionsRetry?
        @Named("startUrl")
        public var startUrl: String?
        public var variables: [String: String]?
        public var version: Int64?

        public init(
            publicId: String,
            allowInsecureCertificates: Bool? = nil,
            basicAuth: Datadog.SyntheticsBasicAuth? = nil,
            body: String? = nil,
            bodyType: String? = nil,
            cookies: String? = nil,
            deviceIds: [String]? = nil,
            followRedirects: Bool? = nil,
            headers: [String: String]? = nil,
            locations: [String]? = nil,
            metadata: Datadog.SyntheticsCIBatchMetadata? = nil,
            retry: Datadog.SyntheticsTestOptionsRetry? = nil,
            startUrl: String? = nil,
            variables: [String: String]? = nil,
            version: Int64? = nil
        ) {
            self.publicId = publicId
            self.allowInsecureCertificates = allowInsecureCertificates
            self.basicAuth = basicAuth
            self.body = body
            self.bodyType = bodyType
            self.cookies = cookies
            self.deviceIds = deviceIds
            self.followRedirects = followRedirects
            self.headers = headers
            self.locations = locations
            self.metadata = metadata
            self.retry = retry
            self.startUrl = startUrl
            self.variables = variables
            self.version = version
        }
    }
}
