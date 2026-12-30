public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGoogleCloudStorageDestinationCompressionZstd: Hashable, Sendable, JSON.Coded {
        public let algorithm: Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompressionZstd.Algorithm
        public var level: Int64

        public init(level: Int64) {
            self.level = level
            self.algorithm = .zstd
        }

        private init(algorithm: Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompressionZstd.Algorithm, level: Int64) {
            self.algorithm = algorithm
            self.level = level
        }
    }
}

extension Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompressionZstd.Algorithm {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompressionZstd {
    public enum Algorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zstd
    }
}
