public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.Unstable.Fleet {
    public struct Tracers: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.Unstable.Fleet {
    public var tracers: Datadog.Path.Unstable.Fleet.Tracers { .init(contract: contract) }
}

extension Datadog.Path.Unstable.Fleet.Tracers {
    public func list(
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil,
        sortAttribute: String? = nil,
        sortDescending: Bool? = nil,
        filter: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.FleetTracersResponse {
        try await self.contract.unstable.fleet.tracers.list(
            DatadogContracts.API.Unstable.Fleet.Tracers.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, sortAttribute: sortAttribute, sortDescending: sortDescending, filter: filter)
        )
    }
}
