import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_18

extension Datadog.Path.V2.Csm.Ownership.Settings {
    public struct Untagged: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Ownership.Settings {
    public var untagged: Datadog.Path.V2.Csm.Ownership.Settings.Untagged { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Ownership.Settings.Untagged {
    public func get() async throws(Datadog.Failure) -> Datadog.OwnershipUntaggedFindingsResponse { try await self.contract.v2.csm.ownership.settings.untagged.get() }
}
