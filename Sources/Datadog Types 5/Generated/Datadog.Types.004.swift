public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberTeam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.MemberTeam.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .memberTeams
        }

        private init(id: String, type: Datadog.MemberTeam.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MemberTeam.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MemberTeam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberTeams = "member_teams"
    }
}
