public import Coder
import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_15
public import IETF_RFC_9562

extension Datadog.Path.V2.AppBuilder.App {
    public struct SelfService: Sendable {
        package let contract: DatadogContracts.API
        package let appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.AppBuilder.App {
    public var selfService: Datadog.Path.V2.AppBuilder.App.SelfService { .init(contract: contract, appId: appId) }
}

extension Datadog.Path.V2.AppBuilder.App.SelfService {
    public func update(data: Datadog.UpdateAppSelfServiceRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.appBuilder.apps.selfService.update(appId: self.appId, DatadogContracts1.V2.AppBuilder.Apps.SelfService.Request.Update(data: data))
    }
}
