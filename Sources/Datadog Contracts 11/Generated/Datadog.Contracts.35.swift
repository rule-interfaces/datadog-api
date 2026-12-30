public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IntegrationInterfaces: IntegrationInterfaces.Interface, Sendable {
        public protocol Interface {
            var anthropicUsageAndCosts: DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts { get }
            var azureOpenai: DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai { get }
            var chatgptEnterprise: DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise { get }
            var claudeCompliance: DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance { get }
            var coreweaveCloud: DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud { get }
            var databricks: DatadogContracts11.V2.IntegrationInterfaces.Databricks { get }
            var elasticCloud: DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud { get }
            var githubCosts: DatadogContracts11.V2.IntegrationInterfaces.GithubCosts { get }
            var nebiusCloud: DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud { get }
            var openaiAuditLogs: DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs { get }
            var openaiCodex: DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex { get }
            var openaiCompliance: DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance { get }
            var openaiModelInference: DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference { get }
            var openaiUsageAndCosts: DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts { get }
            var snowflake: DatadogContracts11.V2.IntegrationInterfaces.Snowflake { get }
            var temporalCloudOpenmetrics: DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics { get }
            var twilio: DatadogContracts11.V2.IntegrationInterfaces.Twilio { get }
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces: HTTP.Interface {}
