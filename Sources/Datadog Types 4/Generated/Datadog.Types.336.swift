public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStateChangeWatchCondition: Hashable, Sendable, JSON.Coded {
        public var kind: Datadog.IssueStateChangeWatchCondition.Kind
        public var deadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: String?
        public var observedCount: Int64?
        public var projection: [String]?
        public var threshold: Int64?

        public init(
            kind: Datadog.IssueStateChangeWatchCondition.Kind,
            deadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: String? = nil,
            observedCount: Int64? = nil,
            projection: [String]? = nil,
            threshold: Int64? = nil
        ) {
            self.kind = kind
            self.deadline = deadline
            self.duration = duration
            self.observedCount = observedCount
            self.projection = projection
            self.threshold = threshold
        }
    }
}

extension Datadog.IssueStateChangeWatchCondition.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OCCURRENCES": .occurrences
            case "CARDINALITY": .cardinality
            case "ELAPSED_TIME": .elapsedTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .occurrences: "OCCURRENCES"
        case .cardinality: "CARDINALITY"
        case .elapsedTime: "ELAPSED_TIME"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueStateChangeWatchCondition {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case occurrences
        case cardinality
        case elapsedTime
        case other(String)
    }
}
