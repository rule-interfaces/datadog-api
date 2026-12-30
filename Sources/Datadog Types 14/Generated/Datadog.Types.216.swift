public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackIntegrationMetadata: Hashable, Sendable, JSON.Coded {
        public var channels: [Datadog.SlackIntegrationMetadataChannelItem]

        public init(channels: [Datadog.SlackIntegrationMetadataChannelItem]) {
            self.channels = channels
        }
    }
}
