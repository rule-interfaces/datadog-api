public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Synthetics {
    public struct Downtime: Sendable {
        package let contract: DatadogContracts.API
        package let downtimeId: String
    }
}

extension Datadog.Path.V2.Synthetics {
    public func downtime(_ downtimeId: String) -> Datadog.Path.V2.Synthetics.Downtime { .init(contract: contract, downtimeId: downtimeId) }
}

extension Datadog.Path.V2.Synthetics.Downtime {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimeResponse { try await self.contract.v2.synthetics.downtimes.get(downtimeId: self.downtimeId) }

    public func replace(data: Datadog.SyntheticsDowntimeDataRequest) async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimeResponse {
        try await self.contract.v2.synthetics.downtimes.replace(downtimeId: self.downtimeId, DatadogContracts12.V2.Synthetics.Downtimes.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.synthetics.downtimes.delete(downtimeId: self.downtimeId) }
}
