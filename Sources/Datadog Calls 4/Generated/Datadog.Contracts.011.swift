public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_13
public import Datadog_Types_18
public import IETF_RFC_9562

extension Datadog.Path.V2.Rum.Config {
    public struct App: Sendable {
        package let contract: DatadogContracts.API
        package let appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Rum.Config {
    public func app(_ appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Rum.Config.App { .init(contract: contract, appId: appId) }
}

extension Datadog.Path.V2.Rum.Config.App {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMArchiveConfigResponse { try await self.contract.v2.rum.config.archive.get(appId: self.appId) }

    public func replace(data: Datadog.RUMArchiveConfigUpsertData) async throws(Datadog.Failure) -> Datadog.RUMArchiveConfigResponse {
        try await self.contract.v2.rum.config.archive.replace(appId: self.appId, DatadogContracts18.V2.Rum.Config.Archive.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.config.archive.delete(appId: self.appId) }
}
