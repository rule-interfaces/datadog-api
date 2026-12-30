public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_25
public import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_19
public import IETF_RFC_3339

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public struct SituationalKnowledge: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public var situationalKnowledge: Datadog.Path.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge {
    public func list(
        filterQuery: String? = nil,
        filterStatus: DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.ListQuery.FilterStatus? = nil,
        filterId: [String]? = nil,
        filterAuthorUuid: [String]? = nil,
        filterExpiresBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterExpiresAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sort: String? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityAgentSituationalKnowledgeListResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.situationalKnowledge.list(
            DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.ListQuery(
                filterQuery: filterQuery,
                filterStatus: filterStatus,
                filterId: filterId,
                filterAuthorUuid: filterAuthorUuid,
                filterExpiresBefore: filterExpiresBefore,
                filterExpiresAfter: filterExpiresAfter,
                sort: sort,
                pageNumber: pageNumber,
                pageSize: pageSize
            )
        )
    }

    public func create(data: Datadog.SecurityAgentSituationalKnowledgeCreateData) async throws(Datadog.Failure) -> Datadog.SecurityAgentSituationalKnowledgeResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.situationalKnowledge.create(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.Create(data: data))
    }
}
