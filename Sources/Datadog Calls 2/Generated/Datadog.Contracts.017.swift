public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_11
public import Datadog_Types_17
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct SubjectType: Sendable {
        package let contract: DatadogContracts.API
        package let subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments {
    public func subjectType(_ subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiments.SubjectType { .init(contract: contract, subjectTypeId: subjectTypeId) }
}

extension Datadog.Path.V2.Experiments.SubjectType {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsSubjectTypeV2DTO {
        try await self.contract.v2.experiments.subjectTypes.get(subjectTypeId: self.subjectTypeId, DatadogContracts8.V2.Experiments.SubjectTypes.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.ExperimentsPatchSubjectTypeV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsSubjectTypeV2DTO {
        try await self.contract.v2.experiments.subjectTypes.update(subjectTypeId: self.subjectTypeId, DatadogContracts8.V2.Experiments.SubjectTypes.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.experiments.subjectTypes.delete(subjectTypeId: self.subjectTypeId) }

    public func `default`() async throws(Datadog.Failure) { try await self.contract.v2.experiments.subjectTypes.`default`(subjectTypeId: self.subjectTypeId) }
}
