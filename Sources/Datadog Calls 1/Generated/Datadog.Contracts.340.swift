import Datadog_Contracts_8
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.Experiments {
    public struct SubjectTypes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Experiments {
    public var subjectTypes: Datadog.Path.V2.Experiments.SubjectTypes { .init(contract: contract) }
}

extension Datadog.Path.V2.Experiments.SubjectTypes {
    public func list(
        include: String? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        search: String? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsSubjectTypeV2DTOArray {
        try await self.contract.v2.experiments.subjectTypes.list(
            DatadogContracts8.V2.Experiments.SubjectTypes.Request.ListQuery(include: include, pageLimit: pageLimit, pageOffset: pageOffset, search: search, sort: sort)
        )
    }

    public func create(data: Datadog.ExperimentsCreateSubjectTypeV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsSubjectTypeV2DTO {
        try await self.contract.v2.experiments.subjectTypes.create(DatadogContracts8.V2.Experiments.SubjectTypes.Request.Create(data: data))
    }
}
