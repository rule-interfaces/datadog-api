public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStateChangeByRegressionVersionAwareAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var next: Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Next
        public var previous: Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Previous
        public let reason: Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Reason
        public var regression: Datadog.IssueStateChangeRegression?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            next: Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Next,
            previous: Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Previous,
            regression: Datadog.IssueStateChangeRegression? = nil
        ) {
            self.createdAt = createdAt
            self.next = next
            self.previous = previous
            self.regression = regression
            self.reason = .regressionVersionAware
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            next: Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Next,
            previous: Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Previous,
            reason: Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Reason,
            regression: Datadog.IssueStateChangeRegression?
        ) {
            self.createdAt = createdAt
            self.next = next
            self.previous = previous
            self.reason = reason
            self.regression = regression
        }
    }
}

extension Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Next {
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

extension Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Previous {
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

extension Datadog.IssueStateChangeByRegressionVersionAwareAttributes.Reason {
    public var description: String { rawValue }
}

extension Datadog.IssueStateChangeByRegressionVersionAwareAttributes {
    public enum Next: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueStateChangeByRegressionVersionAwareAttributes {
    public enum Previous: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueStateChangeByRegressionVersionAwareAttributes {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regressionVersionAware = "REGRESSION_VERSION_AWARE"
    }
}
