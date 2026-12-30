public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineCrowdStrikeFdrSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var region: String
        public let type: Datadog.ObservabilityPipelineCrowdStrikeFdrSource.TypeValue
        public var accessKeyIdKey: String?
        public var clientConcurrency: Int64?
        public var maxNumberOfMessages: Int64?
        public var secretAccessKeyKey: String?
        public var tls: Datadog.ObservabilityPipelineTls?
        public var urlKey: String?
        public var visibilityTimeoutSecs: Int64?

        public init(
            id: String,
            region: String,
            accessKeyIdKey: String? = nil,
            clientConcurrency: Int64? = nil,
            maxNumberOfMessages: Int64? = nil,
            secretAccessKeyKey: String? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil,
            urlKey: String? = nil,
            visibilityTimeoutSecs: Int64? = nil
        ) {
            self.id = id
            self.region = region
            self.accessKeyIdKey = accessKeyIdKey
            self.clientConcurrency = clientConcurrency
            self.maxNumberOfMessages = maxNumberOfMessages
            self.secretAccessKeyKey = secretAccessKeyKey
            self.tls = tls
            self.urlKey = urlKey
            self.visibilityTimeoutSecs = visibilityTimeoutSecs
            self.type = .crowdstrikeFdr
        }

        private init(
            id: String,
            region: String,
            type: Datadog.ObservabilityPipelineCrowdStrikeFdrSource.TypeValue,
            accessKeyIdKey: String?,
            clientConcurrency: Int64?,
            maxNumberOfMessages: Int64?,
            secretAccessKeyKey: String?,
            tls: Datadog.ObservabilityPipelineTls?,
            urlKey: String?,
            visibilityTimeoutSecs: Int64?
        ) {
            self.id = id
            self.region = region
            self.type = type
            self.accessKeyIdKey = accessKeyIdKey
            self.clientConcurrency = clientConcurrency
            self.maxNumberOfMessages = maxNumberOfMessages
            self.secretAccessKeyKey = secretAccessKeyKey
            self.tls = tls
            self.urlKey = urlKey
            self.visibilityTimeoutSecs = visibilityTimeoutSecs
        }
    }
}

extension Datadog.ObservabilityPipelineCrowdStrikeFdrSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineCrowdStrikeFdrSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crowdstrikeFdr = "crowdstrike_fdr"
    }
}
