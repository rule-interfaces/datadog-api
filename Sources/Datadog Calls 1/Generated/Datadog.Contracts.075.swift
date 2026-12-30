public import Coder
import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.AppBuilder.App {
    public struct Deployment: Sendable {
        package let contract: DatadogContracts.API
        package let appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.AppBuilder.App {
    public var deployment: Datadog.Path.V2.AppBuilder.App.Deployment { .init(contract: contract, appId: appId) }
}

extension Datadog.Path.V2.AppBuilder.App.Deployment {
    public func create() async throws(Datadog.Failure) -> Datadog.PublishAppResponse { try await self.contract.v2.appBuilder.apps.deployment.create(appId: self.appId) }

    public func delete() async throws(Datadog.Failure) -> Datadog.UnpublishAppResponse { try await self.contract.v2.appBuilder.apps.deployment.delete(appId: self.appId) }
}
