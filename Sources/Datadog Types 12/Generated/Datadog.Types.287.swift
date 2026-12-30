public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStateChangeByIssueWatchAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var next: Datadog.IssueStateChangeByIssueWatchAttributes.Next
        public var previous: Datadog.IssueStateChangeByIssueWatchAttributes.Previous
        public let reason: Datadog.IssueStateChangeByIssueWatchAttributes.Reason
        public var watch: [Datadog.IssueStateChangeWatchCondition]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            next: Datadog.IssueStateChangeByIssueWatchAttributes.Next,
            previous: Datadog.IssueStateChangeByIssueWatchAttributes.Previous,
            watch: [Datadog.IssueStateChangeWatchCondition]? = nil
        ) {
            self.createdAt = createdAt
            self.next = next
            self.previous = previous
            self.watch = watch
            self.reason = .issueWatch
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            next: Datadog.IssueStateChangeByIssueWatchAttributes.Next,
            previous: Datadog.IssueStateChangeByIssueWatchAttributes.Previous,
            reason: Datadog.IssueStateChangeByIssueWatchAttributes.Reason,
            watch: [Datadog.IssueStateChangeWatchCondition]?
        ) {
            self.createdAt = createdAt
            self.next = next
            self.previous = previous
            self.reason = reason
            self.watch = watch
        }
    }
}

extension Datadog.IssueStateChangeByIssueWatchAttributes.Next {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "ACKNOWLEDGED": .acknowledged
            case "RESOLVED": .resolved
            case "IGNORED": .ignored
            case "EXCLUDED": .excluded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .acknowledged: "ACKNOWLEDGED"
        case .resolved: "RESOLVED"
        case .ignored: "IGNORED"
        case .excluded: "EXCLUDED"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueStateChangeByIssueWatchAttributes.Previous {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "ACKNOWLEDGED": .acknowledged
            case "RESOLVED": .resolved
            case "IGNORED": .ignored
            case "EXCLUDED": .excluded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .acknowledged: "ACKNOWLEDGED"
        case .resolved: "RESOLVED"
        case .ignored: "IGNORED"
        case .excluded: "EXCLUDED"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueStateChangeByIssueWatchAttributes.Reason {
    public var description: String { rawValue }
}

extension Datadog.IssueStateChangeByIssueWatchAttributes {
    public enum Next: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueStateChangeByIssueWatchAttributes {
    public enum Previous: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueStateChangeByIssueWatchAttributes {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issueWatch = "ISSUE_WATCH"
    }
}
