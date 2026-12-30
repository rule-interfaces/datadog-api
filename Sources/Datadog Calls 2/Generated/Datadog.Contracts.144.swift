public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_20
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.ElasticCloud {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.ElasticCloud {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.ElasticCloud.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.ElasticCloud.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.ElasticCloudIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.elasticCloud.accounts.list() }

    public func create(data: Datadog.ElasticCloudIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.ElasticCloudIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.elasticCloud.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Request.Create(data: data))
    }
}
