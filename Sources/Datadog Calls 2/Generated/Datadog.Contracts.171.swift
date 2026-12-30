public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_19
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.TemporalCloudOpenmetrics {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.TemporalCloudOpenmetrics {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.TemporalCloudOpenMetricsIntegrationAccountsResponse {
        try await self.contract.v2.integrationInterfaces.temporalCloudOpenmetrics.accounts.list()
    }

    public func create(data: Datadog.TemporalCloudOpenMetricsIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.TemporalCloudOpenMetricsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.temporalCloudOpenmetrics.accounts.create(
            DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Request.Create(data: data)
        )
    }
}
