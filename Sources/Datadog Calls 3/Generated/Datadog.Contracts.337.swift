public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Synthetics {
    public struct Downtimes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics {
    public var downtimes: Datadog.Path.V2.Synthetics.Downtimes { .init(contract: contract) }
}

extension Datadog.Path.V2.Synthetics.Downtimes {
    public func list(filterTestIds: String? = nil, filterActive: String? = nil) async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimesResponse {
        try await self.contract.v2.synthetics.downtimes.list(DatadogContracts12.V2.Synthetics.Downtimes.Request.ListQuery(filterTestIds: filterTestIds, filterActive: filterActive))
    }

    public func create(data: Datadog.SyntheticsDowntimeDataRequest) async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimeResponse {
        try await self.contract.v2.synthetics.downtimes.create(DatadogContracts12.V2.Synthetics.Downtimes.Request.Create(data: data))
    }
}
