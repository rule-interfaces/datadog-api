public import Coder
import Datadog_Contracts_8
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct Bandits: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Experiments {
    public var bandits: Datadog.Path.V2.Experiments.Bandits { .init(contract: contract) }
}

extension Datadog.Path.V2.Experiments.Bandits {
    public func list(
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        filterQuery: String? = nil,
        sort: String? = nil,
        filterStatus: [String]? = nil,
        filterSubjectTypeId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        filterTags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditV2ListDTOArray {
        try await self.contract.v2.experiments.bandits.list(
            DatadogContracts8.V2.Experiments.Bandits.Request.ListQuery(
                pageOffset: pageOffset,
                pageLimit: pageLimit,
                filterQuery: filterQuery,
                sort: sort,
                filterStatus: filterStatus,
                filterSubjectTypeId: filterSubjectTypeId,
                filterTags: filterTags
            )
        )
    }

    public func create(data: Datadog.ExperimentsCreateBanditV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditV2DTO {
        try await self.contract.v2.experiments.bandits.create(DatadogContracts8.V2.Experiments.Bandits.Request.Create(data: data))
    }
}
