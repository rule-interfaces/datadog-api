public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20

extension Datadog.Path.Unstable.Fleet {
    public struct Agents: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.Unstable.Fleet {
    public var agents: Datadog.Path.Unstable.Fleet.Agents { .init(contract: contract) }
}

extension Datadog.Path.Unstable.Fleet {
    public struct Schedules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.Unstable.Fleet {
    public var schedules: Datadog.Path.Unstable.Fleet.Schedules { .init(contract: contract) }
}

extension Datadog.Path.Unstable.Fleet.Schedules {
    public func create(data: Datadog.FleetScheduleCreate) async throws(Datadog.Failure) -> Datadog.FleetScheduleResponse {
        try await self.contract.unstable.fleet.schedules.create(DatadogContracts.API.Unstable.Fleet.Schedules.Request.Create(data: data))
    }
}
