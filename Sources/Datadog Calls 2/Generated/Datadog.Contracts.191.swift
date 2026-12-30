public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_20
public import Datadog_Types_24

extension Datadog.Path.V2.Integration.Aws.AwsAccountConfig {
    public struct MetricNameFilterPreview: Sendable {
        package let contract: DatadogContracts.API
        package let awsAccountConfigId: String
    }
}

extension Datadog.Path.V2.Integration.Aws.AwsAccountConfig {
    public var metricNameFilterPreview: Datadog.Path.V2.Integration.Aws.AwsAccountConfig.MetricNameFilterPreview { .init(contract: contract, awsAccountConfigId: awsAccountConfigId) }
}

extension Datadog.Path.V2.Integration.Aws.AwsAccountConfig.MetricNameFilterPreview {
    public func get() async throws(Datadog.Failure) -> Datadog.AWSMetricNameFilterPreviewResponse {
        try await self.contract.v2.integration.aws.accounts.metricNameFilterPreview.get(awsAccountConfigId: self.awsAccountConfigId)
    }

    public func create(data: Datadog.AWSMetricNameFilterPreviewRequestData) async throws(Datadog.Failure) -> Datadog.AWSMetricNameFilterPreviewResponse {
        try await self.contract.v2.integration.aws.accounts.metricNameFilterPreview.create(
            awsAccountConfigId: self.awsAccountConfigId,
            DatadogContracts12.V2.Integration.Aws.Accounts.MetricNameFilterPreview.Request.Create(data: data)
        )
    }
}
