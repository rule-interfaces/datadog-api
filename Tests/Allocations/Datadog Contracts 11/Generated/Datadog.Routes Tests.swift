#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_11
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Delete.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Delete.route", expected: 4) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Delete.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.List.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.Create.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.Get.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.Update.route)
            }
            Self.record("DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts.Delete.route)
            }
        }
    }
#endif
