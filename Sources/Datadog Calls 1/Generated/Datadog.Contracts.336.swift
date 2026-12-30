import Datadog_Contracts_8
public import Datadog_Types
public import Datadog_Types_23

extension Datadog.Path.V2.Experiments {
    public struct Metrics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Experiments {
    public var metrics: Datadog.Path.V2.Experiments.Metrics { .init(contract: contract) }
}

extension Datadog.Path.V2.Experiments.Metrics {
    public func list(
        include: [String]? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        search: String? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricV2DTOArray {
        try await self.contract.v2.experiments.metrics.list(
            DatadogContracts8.V2.Experiments.Metrics.Request.ListQuery(include: include, pageLimit: pageLimit, pageOffset: pageOffset, search: search, sort: sort)
        )
    }

    public func create(data: Datadog.ExperimentsCreateMetricV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricV2DTO {
        try await self.contract.v2.experiments.metrics.create(DatadogContracts8.V2.Experiments.Metrics.Request.Create(data: data))
    }
}
