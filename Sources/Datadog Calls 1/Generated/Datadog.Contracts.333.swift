public import Coder
public import Datadog_Contracts_8
public import Datadog_Types_23
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct Holdouts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Experiments {
    public var holdouts: Datadog.Path.V2.Experiments.Holdouts { .init(contract: contract) }
}

extension Datadog.Path.V2.Experiments.Holdouts {
    public func list(
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        search: String? = nil,
        status: [DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery.Status]? = nil,
        usesDatadogFeatureFlags: Bool? = nil,
        type: [DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery.TypeValue]? = nil,
        subjectTypeId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        eligibleForExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutV2DTOArray {
        try await self.contract.v2.experiments.holdouts.list(
            DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery(
                pageOffset: pageOffset,
                pageLimit: pageLimit,
                search: search,
                status: status,
                usesDatadogFeatureFlags: usesDatadogFeatureFlags,
                type: type,
                subjectTypeId: subjectTypeId,
                eligibleForExperimentId: eligibleForExperimentId,
                sort: sort
            )
        )
    }

    public func create(data: Datadog.ExperimentsCreateHoldoutV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutV2DTO {
        try await self.contract.v2.experiments.holdouts.create(DatadogContracts8.V2.Experiments.Holdouts.Request.CreateRequest(data: data))
    }
}
