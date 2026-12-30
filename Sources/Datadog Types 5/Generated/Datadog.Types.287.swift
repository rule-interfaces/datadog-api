public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonS3GenericEncodingParquet: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ObservabilityPipelineAmazonS3GenericEncodingParquet.TypeValue

        public init() {
            self.type = .parquet
        }

        private init(type: Datadog.ObservabilityPipelineAmazonS3GenericEncodingParquet.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericEncodingParquet.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericEncodingParquet {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parquet
    }
}
