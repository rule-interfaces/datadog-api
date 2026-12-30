public import Datadog_Calls_1
import Datadog_Contracts_25
public import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public struct Investigations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public var investigations: Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Investigations { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Investigations {
    public func list(
        filterSignalId: String? = nil,
        filterTitle: String? = nil,
        filterFrom: String? = nil,
        filterTo: String? = nil,
        filterVerdict: String? = nil,
        filterState: String? = nil,
        filterRuleId: String? = nil,
        filterRuleType: String? = nil,
        filterSignalSeverity: String? = nil,
        filterSignalSource: String? = nil,
        filterTags: String? = nil,
        filterEntity: String? = nil,
        sort: String? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityAgentInvestigationsListResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.investigations.list(
            DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.ListQuery(
                filterSignalId: filterSignalId,
                filterTitle: filterTitle,
                filterFrom: filterFrom,
                filterTo: filterTo,
                filterVerdict: filterVerdict,
                filterState: filterState,
                filterRuleId: filterRuleId,
                filterRuleType: filterRuleType,
                filterSignalSeverity: filterSignalSeverity,
                filterSignalSource: filterSignalSource,
                filterTags: filterTags,
                filterEntity: filterEntity,
                sort: sort,
                pageNumber: pageNumber,
                pageSize: pageSize
            )
        ).body
    }

    public func create(data: Datadog.SecurityAgentInvestigationCreateData) async throws(Datadog.Failure) -> Datadog.SecurityAgentInvestigationResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.investigations.create(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.Create(data: data)).body
    }

    public func listReply(
        filterSignalId: String? = nil,
        filterTitle: String? = nil,
        filterFrom: String? = nil,
        filterTo: String? = nil,
        filterVerdict: String? = nil,
        filterState: String? = nil,
        filterRuleId: String? = nil,
        filterRuleType: String? = nil,
        filterSignalSeverity: String? = nil,
        filterSignalSource: String? = nil,
        filterTags: String? = nil,
        filterEntity: String? = nil,
        sort: String? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.ListHeaders, Datadog.SecurityAgentInvestigationsListResponse> {
        try await self.contract.v2.securityMonitoring.securityAgent.investigations.list(
            DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.ListQuery(
                filterSignalId: filterSignalId,
                filterTitle: filterTitle,
                filterFrom: filterFrom,
                filterTo: filterTo,
                filterVerdict: filterVerdict,
                filterState: filterState,
                filterRuleId: filterRuleId,
                filterRuleType: filterRuleType,
                filterSignalSeverity: filterSignalSeverity,
                filterSignalSource: filterSignalSource,
                filterTags: filterTags,
                filterEntity: filterEntity,
                sort: sort,
                pageNumber: pageNumber,
                pageSize: pageSize
            )
        )
    }

    public func createReply(
        data: Datadog.SecurityAgentInvestigationCreateData
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.CreateHeaders, Datadog.SecurityAgentInvestigationResponse> {
        try await self.contract.v2.securityMonitoring.securityAgent.investigations.create(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.Create(data: data))
    }
}
