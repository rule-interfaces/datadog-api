public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineCrowdStrikeNextGenSiemDestinationCompression: Hashable, Sendable, JSON.Coded {
        public var algorithm: Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestinationCompression.Algorithm
        public var level: Int64?

        public init(algorithm: Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestinationCompression.Algorithm, level: Int64? = nil) {
            self.algorithm = algorithm
            self.level = level
        }
    }
}

extension Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestinationCompression.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "zlib": .zlib
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .zlib: "zlib"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestinationCompression {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case zlib
        case other(String)
    }
}
