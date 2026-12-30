public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackIntegrationMetadataChannelItem: Hashable, Sendable, JSON.Coded {
        public var channelId: String
        public var channelName: String
        public var redirectUrl: String
        public var teamId: String?

        public init(channelId: String, channelName: String, redirectUrl: String, teamId: String? = nil) {
            self.channelId = channelId
            self.channelName = channelName
            self.redirectUrl = redirectUrl
            self.teamId = teamId
        }
    }
}
