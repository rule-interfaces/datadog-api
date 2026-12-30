public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_14
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.Integration.Statuspage {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Statuspage {
    public var account: Datadog.Path.V2.Integration.Statuspage.Account { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Statuspage.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.StatuspageAccountResponse { try await self.contract.v2.integration.statuspage.account.get() }

    public func create(data: Datadog.StatuspageAccountCreateData) async throws(Datadog.Failure) -> Datadog.StatuspageAccountResponse {
        try await self.contract.v2.integration.statuspage.account.create(DatadogContracts12.V2.Integration.Statuspage.Account.Request.Create(data: data))
    }

    public func update(data: Datadog.StatuspageAccountUpdateData) async throws(Datadog.Failure) -> Datadog.StatuspageAccountResponse {
        try await self.contract.v2.integration.statuspage.account.update(DatadogContracts12.V2.Integration.Statuspage.Account.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.statuspage.account.delete() }
}
