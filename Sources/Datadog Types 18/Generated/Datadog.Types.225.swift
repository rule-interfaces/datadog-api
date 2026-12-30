public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonSecurityLakeDestination: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var customSourceName: String
        public var id: String
        public var inputs: [String]
        public var region: String
        public let type: Datadog.ObservabilityPipelineAmazonSecurityLakeDestination.TypeValue
        public var auth: Datadog.ObservabilityPipelineAwsAuth?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(
            bucket: String,
            customSourceName: String,
            id: String,
            inputs: [String],
            region: String,
            auth: Datadog.ObservabilityPipelineAwsAuth? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil
        ) {
            self.bucket = bucket
            self.customSourceName = customSourceName
            self.id = id
            self.inputs = inputs
            self.region = region
            self.auth = auth
            self.buffer = buffer
            self.tls = tls
            self.type = .amazonSecurityLake
        }

        private init(
            bucket: String,
            customSourceName: String,
            id: String,
            inputs: [String],
            region: String,
            type: Datadog.ObservabilityPipelineAmazonSecurityLakeDestination.TypeValue,
            auth: Datadog.ObservabilityPipelineAwsAuth?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            tls: Datadog.ObservabilityPipelineTls?
        ) {
            self.bucket = bucket
            self.customSourceName = customSourceName
            self.id = id
            self.inputs = inputs
            self.region = region
            self.type = type
            self.auth = auth
            self.buffer = buffer
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonSecurityLakeDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAmazonSecurityLakeDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonSecurityLake = "amazon_security_lake"
    }
}
