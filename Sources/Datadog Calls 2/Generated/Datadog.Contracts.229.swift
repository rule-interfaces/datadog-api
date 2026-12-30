public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Integration.Opsgenie {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.Integration.Opsgenie {
    public func account(_ accountId: String) -> Datadog.Path.V2.Integration.Opsgenie.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.Integration.Opsgenie.Account {
    public func update(data: Datadog.OpsgenieAccountUpdateData) async throws(Datadog.Failure) -> Datadog.OpsgenieAccountResponse {
        try await self.contract.v2.integration.opsgenie.accounts.update(accountId: self.accountId, DatadogContracts12.V2.Integration.Opsgenie.Accounts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.opsgenie.accounts.delete(accountId: self.accountId) }
}
