public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTeam: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueTeamAttributes
        public var id: String
        public let type: Datadog.IssueTeam.TypeValue

        public init(attributes: Datadog.IssueTeamAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .team
        }

        private init(attributes: Datadog.IssueTeamAttributes, id: String, type: Datadog.IssueTeam.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueTeam.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueTeam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
