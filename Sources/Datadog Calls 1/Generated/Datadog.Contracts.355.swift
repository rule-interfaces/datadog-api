import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Fleet {
    public struct Schedules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Fleet {
    public var schedules: Datadog.Path.V2.Fleet.Schedules { .init(contract: contract) }
}

extension Datadog.Path.V2.Fleet.Schedules {
    public func list() async throws(Datadog.Failure) -> Datadog.FleetSchedulesV2Response { try await self.contract.v2.fleet.schedules.list() }
}
