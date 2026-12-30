public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineClickhouseDestinationCompressionObject: Hashable, Sendable, JSON.Coded {
        public var algorithm: Datadog.ObservabilityPipelineClickhouseDestinationCompressionObject.Algorithm
        public var level: Int64?

        public init(algorithm: Datadog.ObservabilityPipelineClickhouseDestinationCompressionObject.Algorithm, level: Int64? = nil) {
            self.algorithm = algorithm
            self.level = level
        }
    }
}

extension Datadog.ObservabilityPipelineClickhouseDestinationCompressionObject.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineClickhouseDestinationCompressionObject {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}
