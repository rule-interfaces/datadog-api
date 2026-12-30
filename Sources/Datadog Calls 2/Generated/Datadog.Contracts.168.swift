public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.Snowflake {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.Snowflake {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.Snowflake.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.Snowflake.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.SnowflakeIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.snowflake.accounts.list() }

    public func create(data: Datadog.SnowflakeIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.SnowflakeIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.snowflake.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.Snowflake.Accounts.Request.Create(data: data))
    }
}
