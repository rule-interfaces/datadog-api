public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonDataFirehoseSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ObservabilityPipelineAmazonDataFirehoseSource.TypeValue
        public var addressKey: String?
        public var auth: Datadog.ObservabilityPipelineAwsAuth?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(id: String, addressKey: String? = nil, auth: Datadog.ObservabilityPipelineAwsAuth? = nil, tls: Datadog.ObservabilityPipelineTls? = nil) {
            self.id = id
            self.addressKey = addressKey
            self.auth = auth
            self.tls = tls
            self.type = .amazonDataFirehose
        }

        private init(
            id: String,
            type: Datadog.ObservabilityPipelineAmazonDataFirehoseSource.TypeValue,
            addressKey: String?,
            auth: Datadog.ObservabilityPipelineAwsAuth?,
            tls: Datadog.ObservabilityPipelineTls?
        ) {
            self.id = id
            self.type = type
            self.addressKey = addressKey
            self.auth = auth
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonDataFirehoseSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAmazonDataFirehoseSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonDataFirehose = "amazon_data_firehose"
    }
}
