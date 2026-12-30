public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MSTeamsIntegrationMetadataTeamsItem: Hashable, Sendable, JSON.Coded {
        public var msChannelId: String
        public var msChannelName: String
        public var msTenantId: String
        public var redirectUrl: String

        public init(msChannelId: String, msChannelName: String, msTenantId: String, redirectUrl: String) {
            self.msChannelId = msChannelId
            self.msChannelName = msChannelName
            self.msTenantId = msTenantId
            self.redirectUrl = redirectUrl
        }
    }
}
