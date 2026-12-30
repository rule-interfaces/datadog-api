public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsGetChannelByNameResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MicrosoftTeamsChannelInfoResponseData?

        public init(data: Datadog.MicrosoftTeamsChannelInfoResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsTenantBasedHandlesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MicrosoftTeamsTenantBasedHandleInfoResponseData]

        public init(data: [Datadog.MicrosoftTeamsTenantBasedHandleInfoResponseData]) {
            self.data = data
        }
    }
}
