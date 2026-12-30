public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_16
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct MetricSqlModel: Sendable {
        package let contract: DatadogContracts.API
        package let metricSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments {
    public func metricSqlModel(_ metricSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiments.MetricSqlModel {
        .init(contract: contract, metricSqlModelId: metricSqlModelId)
    }
}

extension Datadog.Path.V2.Experiments.MetricSqlModel {
    public func get(include: [String]? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricSQLModelV2DTO {
        try await self.contract.v2.experiments.metricSqlModels.get(metricSqlModelId: self.metricSqlModelId, DatadogContracts8.V2.Experiments.MetricSqlModels.Request.GetQuery(include: include))
    }

    public func replace(data: Datadog.ExperimentsCreateMetricSQLModelV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsUpdateMetricSQLModelV2Response {
        try await self.contract.v2.experiments.metricSqlModels.replace(metricSqlModelId: self.metricSqlModelId, DatadogContracts8.V2.Experiments.MetricSqlModels.Request.Replace(data: data))
    }
}
