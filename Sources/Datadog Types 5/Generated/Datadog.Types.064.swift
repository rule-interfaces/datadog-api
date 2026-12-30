public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsTenantBasedHandleInfoResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var channelId: String?
        public var channelName: String?
        public var name: String?
        public var teamId: String?
        public var teamName: String?
        public var tenantId: String?
        public var tenantName: String?

        public init(channelId: String? = nil, channelName: String? = nil, name: String? = nil, teamId: String? = nil, teamName: String? = nil, tenantId: String? = nil, tenantName: String? = nil) {
            self.channelId = channelId
            self.channelName = channelName
            self.name = name
            self.teamId = teamId
            self.teamName = teamName
            self.tenantId = tenantId
            self.tenantName = tenantName
        }
    }
}
