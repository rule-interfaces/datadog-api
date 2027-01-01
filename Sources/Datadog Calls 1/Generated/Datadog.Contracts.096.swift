import Datadog_Contracts_1
public import Datadog_Types

extension Datadog.Path.V2.Cases {
    public struct LinkStep: Sendable {
        package let contract: DatadogContracts.API
        package let linkId: String
    }
}

extension Datadog.Path.V2.Cases {
    public func link(_ linkId: String) -> Datadog.Path.V2.Cases.LinkStep { .init(contract: contract, linkId: linkId) }
}

extension Datadog.Path.V2.Cases.LinkStep {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.link.delete(linkId: self.linkId) }
}
