public import Coder
import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_18
public import IETF_RFC_9562

extension Datadog.Path.V2.AppBuilder {
    public struct App: Sendable {
        package let contract: DatadogContracts.API
        package let appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.AppBuilder {
    public func app(_ appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.AppBuilder.App { .init(contract: contract, appId: appId) }
}

extension Datadog.Path.V2.AppBuilder.App {
    public func get(version: String? = nil) async throws(Datadog.Failure) -> Datadog.GetAppResponse {
        try await self.contract.v2.appBuilder.apps.get(appId: self.appId, DatadogContracts1.V2.AppBuilder.Apps.Request.GetQuery(version: version))
    }

    public func update(data: Datadog.UpdateAppRequestData? = nil) async throws(Datadog.Failure) -> Datadog.UpdateAppResponse {
        try await self.contract.v2.appBuilder.apps.update(appId: self.appId, DatadogContracts1.V2.AppBuilder.Apps.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.DeleteAppResponse { try await self.contract.v2.appBuilder.apps.delete(appId: self.appId) }

    public func publishRequest(data: Datadog.CreatePublishRequestRequestData? = nil) async throws(Datadog.Failure) -> Datadog.PublishAppResponse {
        try await self.contract.v2.appBuilder.apps.publishRequest(appId: self.appId, DatadogContracts1.V2.AppBuilder.Apps.Request.PublishRequest(data: data))
    }

    public func revert(version: String) async throws(Datadog.Failure) -> Datadog.UpdateAppResponse {
        try await self.contract.v2.appBuilder.apps.revert(appId: self.appId, DatadogContracts1.V2.AppBuilder.Apps.Request.RevertQuery(version: version))
    }
}
