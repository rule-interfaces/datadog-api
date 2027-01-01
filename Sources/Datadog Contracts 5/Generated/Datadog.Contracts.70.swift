public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IntegrationInterfaces: IntegrationInterfaces.Interface, Sendable {
        public protocol Interface {
            var anthropicUsageAndCosts: DatadogContracts5.V2.IntegrationInterfaces.AnthropicUsageAndCosts { get }
            var azureOpenai: DatadogContracts5.V2.IntegrationInterfaces.AzureOpenai { get }
            var chatgptEnterprise: DatadogContracts5.V2.IntegrationInterfaces.ChatgptEnterprise { get }
            var claudeCompliance: DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance { get }
            var coreweaveCloud: DatadogContracts5.V2.IntegrationInterfaces.CoreweaveCloud { get }
            var databricks: DatadogContracts5.V2.IntegrationInterfaces.Databricks { get }
            var elasticCloud: DatadogContracts5.V2.IntegrationInterfaces.ElasticCloud { get }
            var githubCosts: DatadogContracts5.V2.IntegrationInterfaces.GithubCosts { get }
            var nebiusCloud: DatadogContracts5.V2.IntegrationInterfaces.NebiusCloud { get }
            var openaiAuditLogs: DatadogContracts5.V2.IntegrationInterfaces.OpenaiAuditLogs { get }
            var openaiCodex: DatadogContracts5.V2.IntegrationInterfaces.OpenaiCodex { get }
            var openaiCompliance: DatadogContracts5.V2.IntegrationInterfaces.OpenaiCompliance { get }
            var openaiModelInference: DatadogContracts5.V2.IntegrationInterfaces.OpenaiModelInference { get }
            var openaiUsageAndCosts: DatadogContracts5.V2.IntegrationInterfaces.OpenaiUsageAndCosts { get }
            var snowflake: DatadogContracts5.V2.IntegrationInterfaces.Snowflake { get }
            var temporalCloudOpenmetrics: DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics { get }
            var twilio: DatadogContracts5.V2.IntegrationInterfaces.Twilio { get }
        }
    }
}

extension DatadogContracts5.V2.IntegrationInterfaces: HTTP.Interface {}
