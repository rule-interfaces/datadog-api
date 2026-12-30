public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_20
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.ElasticCloud {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.ElasticCloud {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.ElasticCloud.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.ElasticCloud.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.ElasticCloudIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.elasticCloud.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.ElasticCloudIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.ElasticCloudIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.elasticCloud.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.elasticCloud.accounts.delete(accountId: self.accountId) }
}
