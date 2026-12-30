public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsWorkflowsWebhookHandleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponseData

        public init(data: Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OpsgenieAccountResponseData]

        public init(data: [Datadog.OpsgenieAccountResponseData]) {
            self.data = data
        }
    }
}
