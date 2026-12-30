public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonS3GenericCompressionSnappy: Hashable, Sendable, JSON.Coded {
        public let algorithm: Datadog.ObservabilityPipelineAmazonS3GenericCompressionSnappy.Algorithm

        public init() {
            self.algorithm = .snappy
        }

        private init(algorithm: Datadog.ObservabilityPipelineAmazonS3GenericCompressionSnappy.Algorithm) {
            self.algorithm = algorithm
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericCompressionSnappy.Algorithm {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericCompressionSnappy {
    public enum Algorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case snappy
    }
}
