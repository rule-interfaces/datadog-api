import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Experiments {
    public struct MetricCollections: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Experiments {
    public var metricCollections: Datadog.Path.V2.Experiments.MetricCollections { .init(contract: contract) }
}

extension Datadog.Path.V2.Experiments.MetricCollections {
    public func list(
        include: [String]? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        search: String? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricCollectionV2DTOArray {
        try await self.contract.v2.experiments.metricCollections.list(
            DatadogContracts3.V2.Experiments.MetricCollections.Request.ListQuery(include: include, pageLimit: pageLimit, pageOffset: pageOffset, search: search, sort: sort)
        )
    }

    public func create(data: Datadog.ExperimentsCreateMetricCollectionV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricCollectionV2DTO {
        try await self.contract.v2.experiments.metricCollections.create(DatadogContracts3.V2.Experiments.MetricCollections.Request.Create(data: data))
    }
}
