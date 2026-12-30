public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_18

extension Datadog.Path.V2 {
    public struct OrgGroupPolicyConfigs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var orgGroupPolicyConfigs: Datadog.Path.V2.OrgGroupPolicyConfigs { .init(contract: contract) }
}

extension Datadog.Path.V2.OrgGroupPolicyConfigs {
    public func list() async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyConfigListResponse { try await self.contract.v2.orgGroupPolicyConfigs.list() }
}
