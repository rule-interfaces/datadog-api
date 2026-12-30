public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineElasticsearchDestinationCompression: Hashable, Sendable, JSON.Coded {
        public var algorithm: Datadog.ObservabilityPipelineElasticsearchDestinationCompression.Algorithm
        public var level: Int64?

        public init(algorithm: Datadog.ObservabilityPipelineElasticsearchDestinationCompression.Algorithm, level: Int64? = nil) {
            self.algorithm = algorithm
            self.level = level
        }
    }
}

extension Datadog.ObservabilityPipelineElasticsearchDestinationCompression.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "gzip": .gzip
            case "zlib": .zlib
            case "zstd": .zstd
            case "snappy": .snappy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .gzip: "gzip"
        case .zlib: "zlib"
        case .zstd: "zstd"
        case .snappy: "snappy"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineElasticsearchDestinationCompression {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case gzip
        case zlib
        case zstd
        case snappy
        case other(String)
    }
}
