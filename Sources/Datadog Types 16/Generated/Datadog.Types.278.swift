import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("chatgpt-enterprise-agent-console")
        public var chatgptEnterpriseAgentConsole: Datadog.ChatGPTEnterpriseAgentConsoleIntegrationDataflowResponse?
        @Named("chatgpt-enterprise-cloud-cost-data")
        public var chatgptEnterpriseCloudCostData: Datadog.ChatGPTEnterpriseCloudCostDataIntegrationDataflowResponse?

        public init(
            chatgptEnterpriseAgentConsole: Datadog.ChatGPTEnterpriseAgentConsoleIntegrationDataflowResponse? = nil,
            chatgptEnterpriseCloudCostData: Datadog.ChatGPTEnterpriseCloudCostDataIntegrationDataflowResponse? = nil
        ) {
            self.chatgptEnterpriseAgentConsole = chatgptEnterpriseAgentConsole
            self.chatgptEnterpriseCloudCostData = chatgptEnterpriseCloudCostData
        }
    }
}
