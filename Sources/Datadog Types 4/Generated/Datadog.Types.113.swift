public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueWatchCondition: Hashable, Sendable, JSON.Coded {
        public var kind: Datadog.IssueWatchCondition.Kind
        public var duration: String?
        public var operands: [Datadog.IssueWatchCondition]?
        public var projection: [String]?
        public var threshold: Int64?

        public init(kind: Datadog.IssueWatchCondition.Kind, duration: String? = nil, operands: [Datadog.IssueWatchCondition]? = nil, projection: [String]? = nil, threshold: Int64? = nil) {
            self.kind = kind
            self.duration = duration
            self.operands = operands
            self.projection = projection
            self.threshold = threshold
        }
    }
}

extension Datadog.IssueWatchCondition.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OCCURRENCES": .occurrences
            case "CARDINALITY": .cardinality
            case "ELAPSED_TIME": .elapsedTime
            case "ANY": .any
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .occurrences: "OCCURRENCES"
        case .cardinality: "CARDINALITY"
        case .elapsedTime: "ELAPSED_TIME"
        case .any: "ANY"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueWatchCondition {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case occurrences
        case cardinality
        case elapsedTime
        case any
        case all
        case other(String)
    }
}
