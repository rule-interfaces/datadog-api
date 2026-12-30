import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_22

extension Datadog.Path.V2.Cases {
    public struct View: Sendable {
        package let contract: DatadogContracts.API
        package let viewId: String
    }
}

extension Datadog.Path.V2.Cases {
    public func view(_ viewId: String) -> Datadog.Path.V2.Cases.View { .init(contract: contract, viewId: viewId) }
}

extension Datadog.Path.V2.Cases.View {
    public func get() async throws(Datadog.Failure) -> Datadog.CaseViewResponse { try await self.contract.v2.casesValue.views.get(viewId: self.viewId) }

    public func update(data: Datadog.CaseViewUpdate) async throws(Datadog.Failure) -> Datadog.CaseViewResponse {
        try await self.contract.v2.casesValue.views.update(viewId: self.viewId, DatadogContracts5.V2.CasesValue.Views.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.views.delete(viewId: self.viewId) }
}
