public import Coder
import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_17
public import IETF_RFC_9562

extension Datadog.Path.V2.AppBuilder.App {
    public struct Versions: Sendable {
        package let contract: DatadogContracts.API
        package let appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.AppBuilder.App {
    public var versions: Datadog.Path.V2.AppBuilder.App.Versions { .init(contract: contract, appId: appId) }
}

extension Datadog.Path.V2.AppBuilder.App.Versions {
    public func list(limit: Int64? = nil, page: Int64? = nil) async throws(Datadog.Failure) -> Datadog.ListAppVersionsResponse {
        try await self.contract.v2.appBuilder.apps.versions.list(appId: self.appId, DatadogContracts1.V2.AppBuilder.Apps.Versions.Request.ListQuery(limit: limit, page: page))
    }
}
