import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_22

extension Datadog.Path.V2.Cases {
    public struct Views: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cases {
    public var views: Datadog.Path.V2.Cases.Views { .init(contract: contract) }
}

extension Datadog.Path.V2.Cases.Views {
    public func list(projectId: String) async throws(Datadog.Failure) -> Datadog.CaseViewsResponse {
        try await self.contract.v2.casesValue.views.list(DatadogContracts1.V2.CasesValue.Views.Request.ListQuery(projectId: projectId))
    }

    public func create(data: Datadog.CaseViewCreate) async throws(Datadog.Failure) -> Datadog.CaseViewResponse {
        try await self.contract.v2.casesValue.views.create(DatadogContracts1.V2.CasesValue.Views.Request.Create(data: data))
    }
}
