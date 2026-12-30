public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_18

extension Datadog.Path.V2 {
    public struct OrgConfigs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var orgConfigs: Datadog.Path.V2.OrgConfigs { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgConfigs {
    public func list() async throws(Datadog.Failure) -> Datadog.OrgConfigListResponse { try await self.contract.v2.orgConfigs.list() }
}
