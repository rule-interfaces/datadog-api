public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_16
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct ExposureSqlModel: Sendable {
        package let contract: DatadogContracts.API
        package let exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments {
    public func exposureSqlModel(_ exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiments.ExposureSqlModel {
        .init(contract: contract, exposureSqlModelId: exposureSqlModelId)
    }
}

extension Datadog.Path.V2.Experiments.ExposureSqlModel {
    public func get(include: [String]? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsExposureSQLModelV2DTO {
        try await self.contract.v2.experiments.exposureSqlModels.get(exposureSqlModelId: self.exposureSqlModelId, DatadogContracts8.V2.Experiments.ExposureSqlModels.Request.GetQuery(include: include))
    }

    public func replace(data: Datadog.ExperimentsCreateExposureSQLModelV2RequestData, include: [String]? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsUpdateExposureSQLModelV2Response {
        try await self.contract.v2.experiments.exposureSqlModels.replace(
            exposureSqlModelId: self.exposureSqlModelId,
            DatadogContracts8.V2.Experiments.ExposureSqlModels.Request.ReplaceQuery(include: include),
            DatadogContracts8.V2.Experiments.ExposureSqlModels.Request.Replace(data: data)
        )
    }

    public func archive() async throws(Datadog.Failure) { try await self.contract.v2.experiments.exposureSqlModels.archive(exposureSqlModelId: self.exposureSqlModelId) }

    public func unarchive() async throws(Datadog.Failure) { try await self.contract.v2.experiments.exposureSqlModels.unarchive(exposureSqlModelId: self.exposureSqlModelId) }
}
