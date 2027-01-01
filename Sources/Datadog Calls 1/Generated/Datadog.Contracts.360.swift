import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Fleet {
    public struct Schedule: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Fleet {
    public func schedule(_ id: String) -> Datadog.Path.V2.Fleet.Schedule { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Fleet.Schedule {
    public func get() async throws(Datadog.Failure) -> Datadog.FleetScheduleV2Response { try await self.contract.v2.fleet.schedules.get(id: self.id) }
}
