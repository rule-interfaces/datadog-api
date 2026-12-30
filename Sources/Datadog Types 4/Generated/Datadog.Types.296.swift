public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStateChangeByAutoResolveVersionAwareAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var next: Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Next
        public var previous: Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Previous
        public let reason: Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Reason
        public var issueLastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var issueLastSeenVersion: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            next: Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Next,
            previous: Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Previous,
            issueLastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            issueLastSeenVersion: String? = nil
        ) {
            self.createdAt = createdAt
            self.next = next
            self.previous = previous
            self.issueLastSeen = issueLastSeen
            self.issueLastSeenVersion = issueLastSeenVersion
            self.reason = .autoResolveVersionAware
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            next: Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Next,
            previous: Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Previous,
            reason: Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Reason,
            issueLastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            issueLastSeenVersion: String?
        ) {
            self.createdAt = createdAt
            self.next = next
            self.previous = previous
            self.reason = reason
            self.issueLastSeen = issueLastSeen
            self.issueLastSeenVersion = issueLastSeenVersion
        }
    }
}

extension Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Next {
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

extension Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Previous {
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

extension Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.Reason {
    public var description: String { rawValue }
}

extension Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes {
    public enum Next: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes {
    public enum Previous: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case autoResolveVersionAware = "AUTO_RESOLVE_VERSION_AWARE"
    }
}
