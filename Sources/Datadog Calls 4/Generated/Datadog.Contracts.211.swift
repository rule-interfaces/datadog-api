public import Datadog_Calls_1
import Datadog_Contracts_25
public import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public struct Skills: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public var skills: Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Skills { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Skills {
    public func list(
        filterStatus: DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Request.ListQuery.FilterStatus? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityAgentSkillListResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.skills.list(
            DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Request.ListQuery(filterStatus: filterStatus, pageNumber: pageNumber, pageSize: pageSize)
        )
    }

    public func create(data: Datadog.SecurityAgentSkillCreateData) async throws(Datadog.Failure) -> Datadog.SecurityAgentSkillResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.skills.create(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Request.Create(data: data))
    }
}
