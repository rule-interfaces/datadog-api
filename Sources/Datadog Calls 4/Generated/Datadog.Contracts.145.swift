public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_23

extension Datadog.Path.V2.Security {
    public struct RemediationGroup: Sendable {
        package let contract: DatadogContracts.API
        package let remediationGroupId: String
    }
}

extension Datadog.Path.V2.Security {
    public func remediationGroup(_ remediationGroupId: String) -> Datadog.Path.V2.Security.RemediationGroup { .init(contract: contract, remediationGroupId: remediationGroupId) }
}

extension Datadog.Path.V2.Security.RemediationGroup {
    public func get() async throws(Datadog.Failure) -> Datadog.GetRemediationGroupResponse { try await self.contract.v2.security.remediationGroups.get(remediationGroupId: self.remediationGroupId) }
}
