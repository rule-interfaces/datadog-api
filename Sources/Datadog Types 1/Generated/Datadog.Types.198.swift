public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseNotificationRuleRecipientData: Hashable, Sendable, JSON.Coded {
        public var channel: String?
        public var channelId: String?
        public var channelName: String?
        public var connectorName: String?
        public var email: String?
        public var name: String?
        public var serviceName: String?
        public var teamId: String?
        public var teamName: String?
        public var tenantId: String?
        public var tenantName: String?
        public var workspace: String?
        public var workspaceId: String?

        public init(
            channel: String? = nil,
            channelId: String? = nil,
            channelName: String? = nil,
            connectorName: String? = nil,
            email: String? = nil,
            name: String? = nil,
            serviceName: String? = nil,
            teamId: String? = nil,
            teamName: String? = nil,
            tenantId: String? = nil,
            tenantName: String? = nil,
            workspace: String? = nil,
            workspaceId: String? = nil
        ) {
            self.channel = channel
            self.channelId = channelId
            self.channelName = channelName
            self.connectorName = connectorName
            self.email = email
            self.name = name
            self.serviceName = serviceName
            self.teamId = teamId
            self.teamName = teamName
            self.tenantId = tenantId
            self.tenantName = tenantName
            self.workspace = workspace
            self.workspaceId = workspaceId
        }
    }
}
