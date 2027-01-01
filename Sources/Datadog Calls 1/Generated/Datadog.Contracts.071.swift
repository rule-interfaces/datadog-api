public import Coder
import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_15
public import IETF_RFC_9562

extension Datadog.Path.V2.AppBuilder.App {
    public struct ProtectionLevel: Sendable {
        package let contract: DatadogContracts.API
        package let appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.AppBuilder.App {
    public var protectionLevel: Datadog.Path.V2.AppBuilder.App.ProtectionLevel { .init(contract: contract, appId: appId) }
}

extension Datadog.Path.V2.AppBuilder.App.ProtectionLevel {
    public func update(data: Datadog.UpdateAppProtectionLevelRequestData? = nil) async throws(Datadog.Failure) -> Datadog.UpdateAppResponse {
        try await self.contract.v2.appBuilder.apps.protectionLevel.update(appId: self.appId, DatadogContracts1.V2.AppBuilder.Apps.ProtectionLevel.Request.Update(data: data))
    }
}
