public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendTeamsMessageAction: Hashable, Sendable, JSON.Coded {
        public var channel: String
        public var team: String
        public var tenant: String
        public let type: Datadog.SendTeamsMessageAction.TypeValue

        public init(channel: String, team: String, tenant: String) {
            self.channel = channel
            self.team = team
            self.tenant = tenant
            self.type = .sendTeamsMessage
        }

        private init(channel: String, team: String, tenant: String, type: Datadog.SendTeamsMessageAction.TypeValue) {
            self.channel = channel
            self.team = team
            self.tenant = tenant
            self.type = type
        }
    }
}

extension Datadog.SendTeamsMessageAction.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SendTeamsMessageAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendTeamsMessage = "send_teams_message"
    }
}
