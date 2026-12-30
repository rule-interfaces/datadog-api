public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsTenantBasedHandleAttributes: Hashable, Sendable, JSON.Coded {
        public var channelId: String?
        public var name: String?
        public var teamId: String?
        public var tenantId: String?

        public init(channelId: String? = nil, name: String? = nil, teamId: String? = nil, tenantId: String? = nil) {
            self.channelId = channelId
            self.name = name
            self.teamId = teamId
            self.tenantId = tenantId
        }
    }
}
