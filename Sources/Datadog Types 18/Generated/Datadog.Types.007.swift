public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsTenantBasedHandleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MicrosoftTeamsTenantBasedHandleResponseData

        public init(data: Datadog.MicrosoftTeamsTenantBasedHandleResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsWorkflowsWebhookHandlesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponseData]

        public init(data: [Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponseData]) {
            self.data = data
        }
    }
}
