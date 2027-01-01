import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("chatgpt-enterprise-agent-console")
        public var chatgptEnterpriseAgentConsole: Datadog.ChatGPTEnterpriseAgentConsoleIntegrationDataflowRequest?
        @Named("chatgpt-enterprise-cloud-cost-data")
        public var chatgptEnterpriseCloudCostData: Datadog.ChatGPTEnterpriseCloudCostDataIntegrationDataflowRequest?

        public init(
            chatgptEnterpriseAgentConsole: Datadog.ChatGPTEnterpriseAgentConsoleIntegrationDataflowRequest? = nil,
            chatgptEnterpriseCloudCostData: Datadog.ChatGPTEnterpriseCloudCostDataIntegrationDataflowRequest? = nil
        ) {
            self.chatgptEnterpriseAgentConsole = chatgptEnterpriseAgentConsole
            self.chatgptEnterpriseCloudCostData = chatgptEnterpriseCloudCostData
        }
    }
}
