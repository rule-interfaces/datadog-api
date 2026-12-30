public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesSearchRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var query: String
        public var to: Int64
        public var assigneeIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var orderBy: Datadog.IssuesSearchRequestDataAttributes.OrderBy?
        public var persona: Datadog.IssuesSearchRequestDataAttributes.Persona?
        public var states: [Datadog.IssuesSearchRequestDataAttributes.States]?
        public var teamIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var track: Datadog.IssuesSearchRequestDataAttributes.Track?

        public init(
            from: Int64,
            query: String,
            to: Int64,
            assigneeIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            orderBy: Datadog.IssuesSearchRequestDataAttributes.OrderBy? = nil,
            persona: Datadog.IssuesSearchRequestDataAttributes.Persona? = nil,
            states: [Datadog.IssuesSearchRequestDataAttributes.States]? = nil,
            teamIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            track: Datadog.IssuesSearchRequestDataAttributes.Track? = nil
        ) {
            self.from = from
            self.query = query
            self.to = to
            self.assigneeIds = assigneeIds
            self.orderBy = orderBy
            self.persona = persona
            self.states = states
            self.teamIds = teamIds
            self.track = track
        }
    }
}

extension Datadog.IssuesSearchRequestDataAttributes.OrderBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOTAL_COUNT": .totalCount
            case "FIRST_SEEN": .firstSeen
            case "IMPACTED_SESSIONS": .impactedSessions
            case "PRIORITY": .priority
            case "IMPACTED_ACCOUNTS": .impactedAccounts
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .totalCount: "TOTAL_COUNT"
        case .firstSeen: "FIRST_SEEN"
        case .impactedSessions: "IMPACTED_SESSIONS"
        case .priority: "PRIORITY"
        case .impactedAccounts: "IMPACTED_ACCOUNTS"
        case .other(let value): value
        }
    }
}

extension Datadog.IssuesSearchRequestDataAttributes.Persona {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "BROWSER": .browser
            case "MOBILE": .mobile
            case "BACKEND": .backend
            case "AGENT": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .browser: "BROWSER"
        case .mobile: "MOBILE"
        case .backend: "BACKEND"
        case .agent: "AGENT"
        case .other(let value): value
        }
    }
}

extension Datadog.IssuesSearchRequestDataAttributes.States {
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

extension Datadog.IssuesSearchRequestDataAttributes.Track {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trace": .trace
            case "logs": .logs
            case "rum": .rum
            case "llmobs": .llmobs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trace: "trace"
        case .logs: "logs"
        case .rum: "rum"
        case .llmobs: "llmobs"
        case .other(let value): value
        }
    }
}

extension Datadog.IssuesSearchRequestDataAttributes {
    public enum OrderBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case totalCount
        case firstSeen
        case impactedSessions
        case priority
        case impactedAccounts
        case other(String)
    }
}

extension Datadog.IssuesSearchRequestDataAttributes {
    public enum Persona: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case browser
        case mobile
        case backend
        case agent
        case other(String)
    }
}

extension Datadog.IssuesSearchRequestDataAttributes {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case acknowledged
        case resolved
        case ignored
        case excluded
        case other(String)
    }
}

extension Datadog.IssuesSearchRequestDataAttributes {
    public enum Track: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case logs
        case rum
        case llmobs
        case other(String)
    }
}
