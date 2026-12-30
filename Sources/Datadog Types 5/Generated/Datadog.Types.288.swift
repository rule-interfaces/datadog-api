public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAzureStorageDestinationCompressionZstd: Hashable, Sendable, JSON.Coded {
        public let algorithm: Datadog.ObservabilityPipelineAzureStorageDestinationCompressionZstd.Algorithm
        public var level: Int64

        public init(level: Int64) {
            self.level = level
            self.algorithm = .zstd
        }

        private init(algorithm: Datadog.ObservabilityPipelineAzureStorageDestinationCompressionZstd.Algorithm, level: Int64) {
            self.algorithm = algorithm
            self.level = level
        }
    }
}

extension Datadog.ObservabilityPipelineAzureStorageDestinationCompressionZstd.Algorithm {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAzureStorageDestinationCompressionZstd {
    public enum Algorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zstd
    }
}
