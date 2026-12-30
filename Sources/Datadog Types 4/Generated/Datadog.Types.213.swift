public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTodoAnonymousAssignee: Hashable, Sendable, JSON.Coded {
        public var icon: String
        public var id: String
        public var name: String
        public var source: Datadog.IncidentTodoAnonymousAssignee.Source

        public init(icon: String, id: String, name: String, source: Datadog.IncidentTodoAnonymousAssignee.Source) {
            self.icon = icon
            self.id = id
            self.name = name
            self.source = source
        }
    }
}

extension Datadog.IncidentTodoAnonymousAssignee.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "slack": .slack
            case "microsoft_teams": .microsoftTeams
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .slack: "slack"
        case .microsoftTeams: "microsoft_teams"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentTodoAnonymousAssignee {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case slack
        case microsoftTeams
        case other(String)
    }
}
