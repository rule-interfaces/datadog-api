import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Csm.Ownership {
    public struct Settings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Ownership {
    public var settings: Datadog.Path.V2.Csm.Ownership.Settings { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Ownership.Settings {
    public func get() async throws(Datadog.Failure) -> Datadog.OwnershipSettingsResponse { try await self.contract.v2.csm.ownership.settings.get() }

    public func create(data: Datadog.OwnershipSettingsRequestData) async throws(Datadog.Failure) -> Datadog.OwnershipSettingsResponse {
        try await self.contract.v2.csm.ownership.settings.create(DatadogContracts6.V2.Csm.Ownership.Settings.Request.Create(data: data))
    }
}
