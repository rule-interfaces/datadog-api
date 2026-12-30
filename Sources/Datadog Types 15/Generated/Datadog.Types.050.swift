public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTeamUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.UserTeamUpdate.TypeValue
        public var attributes: Datadog.UserTeamAttributes?

        public init(attributes: Datadog.UserTeamAttributes? = nil) {
            self.attributes = attributes
            self.type = .teamMemberships
        }

        private init(type: Datadog.UserTeamUpdate.TypeValue, attributes: Datadog.UserTeamAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UserTeamUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserTeamUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMemberships = "team_memberships"
    }
}
