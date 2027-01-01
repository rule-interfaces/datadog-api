public import Coder
import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_15
public import IETF_RFC_9562

extension Datadog.Path.V2.AppBuilder.App {
    public struct Favorite: Sendable {
        package let contract: DatadogContracts.API
        package let appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.AppBuilder.App {
    public var favorite: Datadog.Path.V2.AppBuilder.App.Favorite { .init(contract: contract, appId: appId) }
}

extension Datadog.Path.V2.AppBuilder.App.Favorite {
    public func update(data: Datadog.UpdateAppFavoriteRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.appBuilder.apps.favorite.update(appId: self.appId, DatadogContracts1.V2.AppBuilder.Apps.Favorite.Request.Update(data: data))
    }
}
