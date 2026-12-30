public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_24

extension Datadog.Path.V2.OnCall {
    public struct EscalationPolicies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.OnCall {
    public var escalationPolicies: Datadog.Path.V2.OnCall.EscalationPolicies { .init(contract: contract) }
}

extension Datadog.Path.V2.OnCall.EscalationPolicies {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        filterQuery: String? = nil,
        filterTeamId: String? = nil,
        filterUserId: String? = nil,
        filterScheduleId: String? = nil,
        filterTags: String? = nil,
        filterTagsAny: String? = nil,
        include: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.EscalationPolicies {
        try await self.contract.v2.onCall.escalationPolicies.list(
            DatadogContracts15.V2.OnCall.EscalationPolicies.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                filterQuery: filterQuery,
                filterTeamId: filterTeamId,
                filterUserId: filterUserId,
                filterScheduleId: filterScheduleId,
                filterTags: filterTags,
                filterTagsAny: filterTagsAny,
                include: include
            )
        )
    }

    public func create(data: Datadog.EscalationPolicyCreateRequestData, include: String? = nil) async throws(Datadog.Failure) -> Datadog.EscalationPolicy {
        try await self.contract.v2.onCall.escalationPolicies.create(
            DatadogContracts15.V2.OnCall.EscalationPolicies.Request.CreateQuery(include: include),
            DatadogContracts15.V2.OnCall.EscalationPolicies.Request.Create(data: data)
        )
    }
}
