public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineElasticsearchDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineElasticsearchDestination.TypeValue
        public var apiVersion: Datadog.ObservabilityPipelineElasticsearchDestination.ApiVersion?
        public var auth: Datadog.ObservabilityPipelineElasticsearchDestinationAuth?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var bulkIndex: String?
        public var compression: Datadog.ObservabilityPipelineElasticsearchDestinationCompression?
        public var dataStream: Datadog.ObservabilityPipelineElasticsearchDestinationDataStream?
        public var endpointUrlKey: String?
        public var idKey: String?
        public var pipeline: String?
        public var requestRetryPartial: Bool?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(
            id: String,
            inputs: [String],
            apiVersion: Datadog.ObservabilityPipelineElasticsearchDestination.ApiVersion? = nil,
            auth: Datadog.ObservabilityPipelineElasticsearchDestinationAuth? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            bulkIndex: String? = nil,
            compression: Datadog.ObservabilityPipelineElasticsearchDestinationCompression? = nil,
            dataStream: Datadog.ObservabilityPipelineElasticsearchDestinationDataStream? = nil,
            endpointUrlKey: String? = nil,
            idKey: String? = nil,
            pipeline: String? = nil,
            requestRetryPartial: Bool? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.apiVersion = apiVersion
            self.auth = auth
            self.buffer = buffer
            self.bulkIndex = bulkIndex
            self.compression = compression
            self.dataStream = dataStream
            self.endpointUrlKey = endpointUrlKey
            self.idKey = idKey
            self.pipeline = pipeline
            self.requestRetryPartial = requestRetryPartial
            self.tls = tls
            self.type = .elasticsearch
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineElasticsearchDestination.TypeValue,
            apiVersion: Datadog.ObservabilityPipelineElasticsearchDestination.ApiVersion?,
            auth: Datadog.ObservabilityPipelineElasticsearchDestinationAuth?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            bulkIndex: String?,
            compression: Datadog.ObservabilityPipelineElasticsearchDestinationCompression?,
            dataStream: Datadog.ObservabilityPipelineElasticsearchDestinationDataStream?,
            endpointUrlKey: String?,
            idKey: String?,
            pipeline: String?,
            requestRetryPartial: Bool?,
            tls: Datadog.ObservabilityPipelineTls?
        ) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.apiVersion = apiVersion
            self.auth = auth
            self.buffer = buffer
            self.bulkIndex = bulkIndex
            self.compression = compression
            self.dataStream = dataStream
            self.endpointUrlKey = endpointUrlKey
            self.idKey = idKey
            self.pipeline = pipeline
            self.requestRetryPartial = requestRetryPartial
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineElasticsearchDestination.ApiVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "v6": .v6
            case "v7": .v7
            case "v8": .v8
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .v6: "v6"
        case .v7: "v7"
        case .v8: "v8"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineElasticsearchDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineElasticsearchDestination {
    public enum ApiVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case v6
        case v7
        case v8
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineElasticsearchDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elasticsearch
    }
}
