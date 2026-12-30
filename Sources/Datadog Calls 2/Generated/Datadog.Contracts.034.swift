public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_20

extension Datadog.Path.V2.Fleet {
    public struct Deployments: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Fleet {
    public var deployments: Datadog.Path.V2.Fleet.Deployments { .init(contract: contract) }
}

extension Datadog.Path.V2.Fleet.Deployments {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        ascending: Bool? = nil,
        filter: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.FleetDeploymentsV2Response {
        try await self.contract.v2.fleet.deployments.list(
            DatadogContracts9.V2.Fleet.Deployments.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, ascending: ascending, filter: filter)
        )
    }
}
