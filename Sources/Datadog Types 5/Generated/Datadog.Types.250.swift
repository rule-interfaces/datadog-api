public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineClickhouseDestinationBatchEncoding: Hashable, Sendable, JSON.Coded {
        public let codec: Datadog.ObservabilityPipelineClickhouseDestinationBatchEncoding.CodecValue
        public var allowNullableFields: Bool?

        public init(allowNullableFields: Bool? = nil) {
            self.allowNullableFields = allowNullableFields
            self.codec = .arrowStream
        }

        private init(codec: Datadog.ObservabilityPipelineClickhouseDestinationBatchEncoding.CodecValue, allowNullableFields: Bool?) {
            self.codec = codec
            self.allowNullableFields = allowNullableFields
        }
    }
}

extension Datadog.ObservabilityPipelineClickhouseDestinationBatchEncoding.CodecValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineClickhouseDestinationBatchEncoding {
    public enum CodecValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case arrowStream = "arrow_stream"
    }
}
