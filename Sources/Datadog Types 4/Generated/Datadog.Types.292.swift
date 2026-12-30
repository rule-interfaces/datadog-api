public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStateChangeByCaseCreationAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var next: Datadog.IssueStateChangeByCaseCreationAttributes.Next
        public var previous: Datadog.IssueStateChangeByCaseCreationAttributes.Previous
        public let reason: Datadog.IssueStateChangeByCaseCreationAttributes.Reason

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            next: Datadog.IssueStateChangeByCaseCreationAttributes.Next,
            previous: Datadog.IssueStateChangeByCaseCreationAttributes.Previous
        ) {
            self.createdAt = createdAt
            self.next = next
            self.previous = previous
            self.reason = .caseCreation
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            next: Datadog.IssueStateChangeByCaseCreationAttributes.Next,
            previous: Datadog.IssueStateChangeByCaseCreationAttributes.Previous,
            reason: Datadog.IssueStateChangeByCaseCreationAttributes.Reason
        ) {
            self.createdAt = createdAt
            self.next = next
            self.previous = previous
            self.reason = reason
        }
    }
}

extension Datadog.IssueStateChangeByCaseCreationAttributes.Next {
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

extension Datadog.IssueStateChangeByCaseCreationAttributes.Previous {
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

extension Datadog.IssueStateChangeByCaseCreationAttributes.Reason {
    public var description: String { rawValue }
}

extension Datadog.IssueStateChangeByCaseCreationAttributes {
    public enum Next: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueStateChangeByCaseCreationAttributes {
    public enum Previous: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueStateChangeByCaseCreationAttributes {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case caseCreation = "CASE_CREATION"
    }
}
