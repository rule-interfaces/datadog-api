public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.Databricks {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.Databricks {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.Databricks.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.Databricks.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.DatabricksIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.databricks.accounts.list() }

    public func create(data: Datadog.DatabricksIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.DatabricksIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.databricks.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Request.Create(data: data))
    }
}
