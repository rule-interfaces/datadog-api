public import Coder
public import Datadog_Contracts_8
public import Datadog_Types_11
public import Datadog_Types_20
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct Protocols: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Experiments {
    public var protocols: Datadog.Path.V2.Experiments.Protocols { .init(contract: contract) }
}

extension Datadog.Path.V2.Experiments.Protocols {
    public func list(
        filterStatus: [DatadogContracts8.V2.Experiments.Protocols.Request.ListQuery.FilterStatus]? = nil,
        filterPrimaryMetricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterQuery: String? = nil,
        filterSubjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolListResponseArray {
        try await self.contract.v2.experiments.protocols.list(
            DatadogContracts8.V2.Experiments.Protocols.Request.ListQuery(
                filterStatus: filterStatus,
                filterPrimaryMetricId: filterPrimaryMetricId,
                filterQuery: filterQuery,
                filterSubjectTypeId: filterSubjectTypeId,
                pageLimit: pageLimit,
                pageOffset: pageOffset,
                sort: sort
            )
        )
    }

    public func create(data: Datadog.ExperimentsCreateExperimentProtocolRequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse {
        try await self.contract.v2.experiments.protocols.create(DatadogContracts8.V2.Experiments.Protocols.Request.Create(data: data))
    }
}
