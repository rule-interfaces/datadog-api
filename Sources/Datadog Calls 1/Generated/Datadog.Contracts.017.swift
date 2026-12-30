public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.Unstable.Fleet {
    public struct Schedule: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.Unstable.Fleet {
    public func schedule(_ id: String) -> Datadog.Path.Unstable.Fleet.Schedule { .init(contract: contract, id: id) }
}

extension Datadog.Path.Unstable.Fleet.Schedule {
    public func update(data: Datadog.FleetSchedulePatch) async throws(Datadog.Failure) -> Datadog.FleetScheduleResponse {
        try await self.contract.unstable.fleet.schedules.update(id: self.id, DatadogContracts.API.Unstable.Fleet.Schedules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.unstable.fleet.schedules.delete(id: self.id) }

    public func trigger() async throws(Datadog.Failure) -> Datadog.FleetDeploymentResponse { try await self.contract.unstable.fleet.schedules.trigger(id: self.id) }
}
