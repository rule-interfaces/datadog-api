public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Integrations.Cloudflare {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.Integrations.Cloudflare {
    public func account(_ accountId: String) -> Datadog.Path.V2.Integrations.Cloudflare.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.Integrations.Cloudflare.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.CloudflareAccountResponse { try await self.contract.v2.integrations.cloudflare.accounts.get(accountId: self.accountId) }

    public func update(data: Datadog.CloudflareAccountUpdateRequestData) async throws(Datadog.Failure) -> Datadog.CloudflareAccountResponse {
        try await self.contract.v2.integrations.cloudflare.accounts.update(accountId: self.accountId, DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrations.cloudflare.accounts.delete(accountId: self.accountId) }
}
