public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.Integration.Statuspage {
    public struct UrlSettings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Statuspage {
    public var urlSettings: Datadog.Path.V2.Integration.Statuspage.UrlSettings { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Statuspage.UrlSettings {
    public func list() async throws(Datadog.Failure) -> Datadog.StatuspageUrlSettingsResponse { try await self.contract.v2.integration.statuspage.urlSettings.list() }

    public func create(data: Datadog.StatuspageUrlSettingCreateData) async throws(Datadog.Failure) -> Datadog.StatuspageUrlSettingResponse {
        try await self.contract.v2.integration.statuspage.urlSettings.create(DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Request.Create(data: data))
    }
}
