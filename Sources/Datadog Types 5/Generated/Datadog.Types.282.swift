public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonS3DestinationCompressionGzip: Hashable, Sendable, JSON.Coded {
        public let algorithm: Datadog.ObservabilityPipelineAmazonS3DestinationCompressionGzip.Algorithm
        public var level: Int64

        public init(level: Int64) {
            self.level = level
            self.algorithm = .gzip
        }

        private init(algorithm: Datadog.ObservabilityPipelineAmazonS3DestinationCompressionGzip.Algorithm, level: Int64) {
            self.algorithm = algorithm
            self.level = level
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonS3DestinationCompressionGzip.Algorithm {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAmazonS3DestinationCompressionGzip {
    public enum Algorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gzip
    }
}
