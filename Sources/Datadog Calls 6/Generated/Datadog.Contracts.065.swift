public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_24

extension Datadog.Path.V2.TeamStep {
    public struct Members: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public var members: Datadog.Path.V2.TeamStep.Members { .init(contract: contract, teamId: teamId) }
}

extension Datadog.Path.V2.TeamStep.Members {
    public func list(
        filterIsDirectOnly: Bool? = nil,
        filterIncludeServiceAccounts: Bool? = nil,
        filterKeyword: String? = nil,
        include: String? = nil,
        sort: String? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.TeamHierarchyMembersResponse {
        try await self.contract.v2.team.members.list(
            teamId: self.teamId,
            DatadogContracts20.V2.Team.Members.Request.ListQuery(
                filterIsDirectOnly: filterIsDirectOnly,
                filterIncludeServiceAccounts: filterIncludeServiceAccounts,
                filterKeyword: filterKeyword,
                include: include,
                sort: sort,
                pageNumber: pageNumber,
                pageSize: pageSize
            )
        )
    }
}
