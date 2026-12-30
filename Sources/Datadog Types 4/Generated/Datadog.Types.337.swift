public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStateChangePullRequest: Hashable, Sendable, JSON.Coded {
        public var event: Datadog.IssueStateChangePullRequest.Event
        public var id: String
        public var url: String

        public init(event: Datadog.IssueStateChangePullRequest.Event, id: String, url: String) {
            self.event = event
            self.id = id
            self.url = url
        }
    }
}

extension Datadog.IssueStateChangePullRequest.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "linked": .linked
            case "unlinked": .unlinked
            case "merged": .merged
            case "closed": .closed
            case "reopened": .reopened
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linked: "linked"
        case .unlinked: "unlinked"
        case .merged: "merged"
        case .closed: "closed"
        case .reopened: "reopened"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueStateChangePullRequest {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linked
        case unlinked
        case merged
        case closed
        case reopened
        case other(String)
    }
}
