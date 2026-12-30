public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonOpenSearchDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineAmazonOpenSearchDestination.TypeValue
        public var auth: Datadog.ObservabilityPipelineAmazonOpenSearchDestinationAuth?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var bulkIndex: String?
        public var dataStream: Datadog.ObservabilityPipelineOpenSearchDestinationDataStream?
        public var endpointUrlKey: String?

        public init(
            id: String,
            inputs: [String],
            auth: Datadog.ObservabilityPipelineAmazonOpenSearchDestinationAuth? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            bulkIndex: String? = nil,
            dataStream: Datadog.ObservabilityPipelineOpenSearchDestinationDataStream? = nil,
            endpointUrlKey: String? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.auth = auth
            self.buffer = buffer
            self.bulkIndex = bulkIndex
            self.dataStream = dataStream
            self.endpointUrlKey = endpointUrlKey
            self.type = .amazonOpensearch
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineAmazonOpenSearchDestination.TypeValue,
            auth: Datadog.ObservabilityPipelineAmazonOpenSearchDestinationAuth?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            bulkIndex: String?,
            dataStream: Datadog.ObservabilityPipelineOpenSearchDestinationDataStream?,
            endpointUrlKey: String?
        ) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.auth = auth
            self.buffer = buffer
            self.bulkIndex = bulkIndex
            self.dataStream = dataStream
            self.endpointUrlKey = endpointUrlKey
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonOpenSearchDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAmazonOpenSearchDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonOpensearch = "amazon_opensearch"
    }
}
