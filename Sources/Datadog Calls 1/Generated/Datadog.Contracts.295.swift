import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2 {
    public struct DomainAllowlist: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var domainAllowlist: Datadog.Path.V2.DomainAllowlist { .init(contract: contract) }
}

extension Datadog.Path.V2.DomainAllowlist {
    public func get() async throws(Datadog.Failure) -> Datadog.DomainAllowlistResponse { try await self.contract.v2.domainAllowlist.get() }

    public func update(data: Datadog.DomainAllowlist) async throws(Datadog.Failure) -> Datadog.DomainAllowlistResponse {
        try await self.contract.v2.domainAllowlist.update(DatadogContracts7.V2.DomainAllowlist.Request.Update(data: data))
    }
}
