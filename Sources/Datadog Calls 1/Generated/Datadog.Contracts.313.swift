import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Experiments {
    public struct MetricSqlModels: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Experiments {
    public var metricSqlModels: Datadog.Path.V2.Experiments.MetricSqlModels { .init(contract: contract) }
}

extension Datadog.Path.V2.Experiments.MetricSqlModels {
    public func list(include: [String]? = nil, pageLimit: Int64? = nil, pageOffset: Int64? = nil, sort: String? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricSQLModelV2DTOArray {
        try await self.contract.v2.experiments.metricSqlModels.list(
            DatadogContracts3.V2.Experiments.MetricSqlModels.Request.ListQuery(include: include, pageLimit: pageLimit, pageOffset: pageOffset, sort: sort)
        )
    }

    public func create(data: Datadog.ExperimentsCreateMetricSQLModelV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricSQLModelV2DTO {
        try await self.contract.v2.experiments.metricSqlModels.create(DatadogContracts3.V2.Experiments.MetricSqlModels.Request.Create(data: data))
    }
}
