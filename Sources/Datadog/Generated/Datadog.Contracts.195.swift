public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct TeamHierarchyLink: Sendable {
        package let contract: DatadogContracts.API
        package let linkId: String
    }
}

extension Datadog.Path.V2 {
    public func teamHierarchyLink(_ linkId: String) -> Datadog.Path.V2.TeamHierarchyLink { .init(contract: contract, linkId: linkId) }
}

extension Datadog.Path.V2.TeamHierarchyLink {
    public func get() async throws(Datadog.Failure) -> Datadog.TeamHierarchyLinkResponse { try await self.contract.v2.teamHierarchyLinks.get(linkId: self.linkId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.teamHierarchyLinks.delete(linkId: self.linkId) }
}
