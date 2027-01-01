public import Datadog_Calls_1
import Datadog_Contracts_3
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct DowntimeStep: Sendable {
        package let contract: DatadogContracts.API
        package let downtimeId: String
    }
}

extension Datadog.Path.V2 {
    public func downtime(_ downtimeId: String) -> Datadog.Path.V2.DowntimeStep { .init(contract: contract, downtimeId: downtimeId) }
}

extension Datadog.Path.V2.DowntimeStep {
    public func get(include: String? = nil, withRunAs: Bool? = nil) async throws(Datadog.Failure) -> Datadog.DowntimeResponse {
        try await self.contract.v2.downtime.get(downtimeId: self.downtimeId, DatadogContracts3.V2.Downtime.Request.GetQuery(include: include, withRunAs: withRunAs))
    }

    public func update(data: Datadog.DowntimeUpdateRequestData) async throws(Datadog.Failure) -> Datadog.DowntimeResponse {
        try await self.contract.v2.downtime.update(downtimeId: self.downtimeId, DatadogContracts3.V2.Downtime.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.downtime.delete(downtimeId: self.downtimeId) }
}
