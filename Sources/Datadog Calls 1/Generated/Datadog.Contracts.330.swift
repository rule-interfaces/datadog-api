public import Coder
import Datadog_Contracts_8
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_24
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct Experiments: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var experiments: Datadog.Path.V2.Experiments { .init(contract: contract) }
}

extension Datadog.Path.V2.Experiments {
    public func list(
        concludedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        protocolId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        resultsUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        resultsUpdatedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        search: String? = nil,
        sort: String? = nil,
        status: [String]? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentV2ListDTOArray {
        try await self.contract.v2.experiments.list(
            DatadogContracts8.V2.Experiments.Request.ListQuery(
                concludedSince: concludedSince,
                createdSince: createdSince,
                pageLimit: pageLimit,
                pageOffset: pageOffset,
                protocolId: protocolId,
                resultsUpdatedBefore: resultsUpdatedBefore,
                resultsUpdatedSince: resultsUpdatedSince,
                search: search,
                sort: sort,
                status: status,
                tags: tags
            )
        )
    }

    public func create(data: Datadog.ExperimentsCreateExperimentV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentV2DTO {
        try await self.contract.v2.experiments.create(DatadogContracts8.V2.Experiments.Request.Create(data: data))
    }
}
