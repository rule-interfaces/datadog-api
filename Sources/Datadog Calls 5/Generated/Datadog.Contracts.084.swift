public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_18

extension Datadog.Path.V2.Synthetics.Settings {
    public struct OnDemandConcurrencyCap: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics.Settings {
    public var onDemandConcurrencyCap: Datadog.Path.V2.Synthetics.Settings.OnDemandConcurrencyCap { .init(contract: contract) }
}

extension Datadog.Path.V2.Synthetics.Settings.OnDemandConcurrencyCap {
    public func get() async throws(Datadog.Failure) -> Datadog.OnDemandConcurrencyCapResponse { try await self.contract.v2.synthetics.settings.onDemandConcurrencyCap.get() }

    public func create(onDemandConcurrencyCap: Double? = nil) async throws(Datadog.Failure) -> Datadog.OnDemandConcurrencyCapResponse {
        try await self.contract.v2.synthetics.settings.onDemandConcurrencyCap.create(
            DatadogContracts20.V2.Synthetics.Settings.OnDemandConcurrencyCap.Request.Create(onDemandConcurrencyCap: onDemandConcurrencyCap)
        )
    }
}
