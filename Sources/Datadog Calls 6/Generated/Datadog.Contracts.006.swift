public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2 {
    public struct OrgConfig: Sendable {
        package let contract: DatadogContracts.API
        package let orgConfigName: String
    }
}

extension Datadog.Path.V2 {
    public func orgConfig(_ orgConfigName: String) -> Datadog.Path.V2.OrgConfig { .init(contract: contract, orgConfigName: orgConfigName) }
}

extension Datadog.Path.V2.OrgConfig {
    public func get() async throws(Datadog.Failure) -> Datadog.OrgConfigGetResponse { try await self.contract.v2.orgConfigs.get(orgConfigName: self.orgConfigName) }

    public func update(data: Datadog.OrgConfigWrite) async throws(Datadog.Failure) -> Datadog.OrgConfigGetResponse {
        try await self.contract.v2.orgConfigs.update(orgConfigName: self.orgConfigName, DatadogContracts16.V2.OrgConfigs.Request.Update(data: data))
    }
}
