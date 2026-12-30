public import Coder
import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_15
public import IETF_RFC_9562

extension Datadog.Path.V2.AppBuilder.App {
    public struct VersionName: Sendable {
        package let contract: DatadogContracts.API
        package let appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.AppBuilder.App {
    public var versionName: Datadog.Path.V2.AppBuilder.App.VersionName { .init(contract: contract, appId: appId) }
}

extension Datadog.Path.V2.AppBuilder.App.VersionName {
    public func update(version: String, data: Datadog.UpdateAppVersionNameRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.appBuilder.apps.versionName.update(
            appId: self.appId,
            DatadogContracts4.V2.AppBuilder.Apps.VersionName.Request.UpdateQuery(version: version),
            DatadogContracts4.V2.AppBuilder.Apps.VersionName.Request.Update(data: data)
        )
    }
}
