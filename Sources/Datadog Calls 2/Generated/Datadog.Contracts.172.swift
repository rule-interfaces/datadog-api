public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_19
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.TemporalCloudOpenmetrics {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.TemporalCloudOpenmetrics {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.TemporalCloudOpenMetricsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.temporalCloudOpenmetrics.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.TemporalCloudOpenMetricsIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.TemporalCloudOpenMetricsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.temporalCloudOpenmetrics.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.temporalCloudOpenmetrics.accounts.delete(accountId: self.accountId) }
}
