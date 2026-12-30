public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsTenantBasedHandleRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var channelId: String
        public var name: String
        public var teamId: String
        public var tenantId: String

        public init(channelId: String, name: String, teamId: String, tenantId: String) {
            self.channelId = channelId
            self.name = name
            self.teamId = teamId
            self.tenantId = tenantId
        }
    }
}
