public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Integration.Opsgenie {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Opsgenie {
    public var accounts: Datadog.Path.V2.Integration.Opsgenie.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Opsgenie.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.OpsgenieAccountsResponse { try await self.contract.v2.integration.opsgenie.accounts.list() }

    public func create(data: Datadog.OpsgenieAccountCreateData) async throws(Datadog.Failure) -> Datadog.OpsgenieAccountResponse {
        try await self.contract.v2.integration.opsgenie.accounts.create(DatadogContracts12.V2.Integration.Opsgenie.Accounts.Request.Create(data: data))
    }
}
