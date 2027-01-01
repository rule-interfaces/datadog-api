import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Dashboard.Item.Shared {
    public struct SecureEmbed: Sendable {
        package let contract: DatadogContracts.API
        package let dashboardId: String
    }
}

extension Datadog.Path.V2.Dashboard.Item.Shared {
    public var secureEmbed: Datadog.Path.V2.Dashboard.Item.Shared.SecureEmbed { .init(contract: contract, dashboardId: dashboardId) }
}

extension Datadog.Path.V2.Dashboard.Item.Shared.SecureEmbed {
    public func create(data: Datadog.SecureEmbedCreateRequestData) async throws(Datadog.Failure) -> Datadog.SecureEmbedCreateResponse {
        try await self.contract.v2.dashboard.shared.secureEmbed.create(dashboardId: self.dashboardId, DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Request.Create(data: data))
    }
}
