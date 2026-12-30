public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedTeamRefData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Datadog.ConnectedTeamRefData.TypeValue

        public init(id: String, type: Datadog.ConnectedTeamRefData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ConnectedTeamRefData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github_team": .githubTeam
            case "servicenow_team": .servicenowTeam
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .githubTeam: "github_team"
        case .servicenowTeam: "servicenow_team"
        case .other(let value): value
        }
    }
}

extension Datadog.ConnectedTeamRefData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case githubTeam
        case servicenowTeam
        case other(String)
    }
}
