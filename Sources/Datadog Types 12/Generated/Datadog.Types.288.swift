public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStateChangeByPullRequestLinkAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var next: Datadog.IssueStateChangeByPullRequestLinkAttributes.Next
        public var previous: Datadog.IssueStateChangeByPullRequestLinkAttributes.Previous
        public let reason: Datadog.IssueStateChangeByPullRequestLinkAttributes.Reason
        public var pullRequest: Datadog.IssueStateChangePullRequest?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            next: Datadog.IssueStateChangeByPullRequestLinkAttributes.Next,
            previous: Datadog.IssueStateChangeByPullRequestLinkAttributes.Previous,
            pullRequest: Datadog.IssueStateChangePullRequest? = nil
        ) {
            self.createdAt = createdAt
            self.next = next
            self.previous = previous
            self.pullRequest = pullRequest
            self.reason = .pullRequestLink
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            next: Datadog.IssueStateChangeByPullRequestLinkAttributes.Next,
            previous: Datadog.IssueStateChangeByPullRequestLinkAttributes.Previous,
            reason: Datadog.IssueStateChangeByPullRequestLinkAttributes.Reason,
            pullRequest: Datadog.IssueStateChangePullRequest?
        ) {
            self.createdAt = createdAt
            self.next = next
            self.previous = previous
            self.reason = reason
            self.pullRequest = pullRequest
        }
    }
}

extension Datadog.IssueStateChangeByPullRequestLinkAttributes.Next {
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

extension Datadog.IssueStateChangeByPullRequestLinkAttributes.Previous {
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

extension Datadog.IssueStateChangeByPullRequestLinkAttributes.Reason {
    public var description: String { rawValue }
}

extension Datadog.IssueStateChangeByPullRequestLinkAttributes {
    public enum Next: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueStateChangeByPullRequestLinkAttributes {
    public enum Previous: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueStateChangeByPullRequestLinkAttributes {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pullRequestLink = "PULL_REQUEST_LINK"
    }
}
