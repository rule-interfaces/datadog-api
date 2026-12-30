public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineHttpClientDestinationCompression: Hashable, Sendable, JSON.Coded {
        public let algorithm: Datadog.ObservabilityPipelineHttpClientDestinationCompression.Algorithm

        public init() {
            self.algorithm = .gzip
        }

        private init(algorithm: Datadog.ObservabilityPipelineHttpClientDestinationCompression.Algorithm) {
            self.algorithm = algorithm
        }
    }
}

extension Datadog.ObservabilityPipelineHttpClientDestinationCompression.Algorithm {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineHttpClientDestinationCompression {
    public enum Algorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gzip
    }
}
