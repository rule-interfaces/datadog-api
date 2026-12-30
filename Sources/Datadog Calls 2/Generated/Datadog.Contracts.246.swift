public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.Integration.Statuspage {
    public struct StatuspageUrlSetting: Sendable {
        package let contract: DatadogContracts.API
        package let statuspageUrlSettingId: String
    }
}

extension Datadog.Path.V2.Integration.Statuspage {
    public func statuspageUrlSetting(_ statuspageUrlSettingId: String) -> Datadog.Path.V2.Integration.Statuspage.StatuspageUrlSetting {
        .init(contract: contract, statuspageUrlSettingId: statuspageUrlSettingId)
    }
}

extension Datadog.Path.V2.Integration.Statuspage.StatuspageUrlSetting {
    public func update(data: Datadog.StatuspageUrlSettingUpdateData) async throws(Datadog.Failure) -> Datadog.StatuspageUrlSettingResponse {
        try await self.contract.v2.integration.statuspage.urlSettings.update(
            statuspageUrlSettingId: self.statuspageUrlSettingId,
            DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.statuspage.urlSettings.delete(statuspageUrlSettingId: self.statuspageUrlSettingId) }
}
