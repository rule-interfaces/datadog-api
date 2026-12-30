public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueWatchAction: Hashable, Sendable, JSON.Coded {
        public let kind: Datadog.IssueWatchAction.Kind
        public var from: Datadog.IssueWatchAction.From?
        public var to: Datadog.IssueWatchAction.To?

        public init(from: Datadog.IssueWatchAction.From? = nil, to: Datadog.IssueWatchAction.To? = nil) {
            self.from = from
            self.to = to
            self.kind = .changeIssueState
        }

        private init(kind: Datadog.IssueWatchAction.Kind, from: Datadog.IssueWatchAction.From?, to: Datadog.IssueWatchAction.To?) {
            self.kind = kind
            self.from = from
            self.to = to
        }
    }
}

extension Datadog.IssueWatchAction.From {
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

extension Datadog.IssueWatchAction.Kind {
    public var description: String { rawValue }
}

extension Datadog.IssueWatchAction.To {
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

extension Datadog.IssueWatchAction {
    public enum From: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssueWatchAction {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changeIssueState = "CHANGE_ISSUE_STATE"
    }
}

extension Datadog.IssueWatchAction {
    public enum To: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}
