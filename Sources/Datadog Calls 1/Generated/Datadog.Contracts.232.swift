import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Dashboard.Item.Shared {
    public struct SecureEmbedStep: Sendable {
        package let contract: DatadogContracts.API
        package let dashboardId: String
        package let token: String
    }
}

extension Datadog.Path.V2.Dashboard.Item.Shared {
    public func secureEmbed(_ token: String) -> Datadog.Path.V2.Dashboard.Item.Shared.SecureEmbedStep { .init(contract: contract, dashboardId: dashboardId, token: token) }
}

extension Datadog.Path.V2.Dashboard.Item.Shared.SecureEmbedStep {
    public func get() async throws(Datadog.Failure) -> Datadog.SecureEmbedGetResponse { try await self.contract.v2.dashboard.shared.secureEmbed.get(dashboardId: self.dashboardId, token: self.token) }

    public func update(data: Datadog.SecureEmbedUpdateRequestData) async throws(Datadog.Failure) -> Datadog.SecureEmbedUpdateResponse {
        try await self.contract.v2.dashboard.shared.secureEmbed.update(dashboardId: self.dashboardId, token: self.token, DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.dashboard.shared.secureEmbed.delete(dashboardId: self.dashboardId, token: self.token) }
}
