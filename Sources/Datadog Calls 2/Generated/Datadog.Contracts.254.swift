public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Integrations.Cloudflare {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integrations.Cloudflare {
    public var accounts: Datadog.Path.V2.Integrations.Cloudflare.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Integrations.Cloudflare.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.CloudflareAccountsResponse { try await self.contract.v2.integrations.cloudflare.accounts.list() }

    public func create(data: Datadog.CloudflareAccountCreateRequestData) async throws(Datadog.Failure) -> Datadog.CloudflareAccountResponse {
        try await self.contract.v2.integrations.cloudflare.accounts.create(DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Request.Create(data: data))
    }
}
