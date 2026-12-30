public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_23

extension Datadog.Path.V2.SensitiveDataScanner {
    public struct Group: Sendable {
        package let contract: DatadogContracts.API
        package let groupId: String
    }
}

extension Datadog.Path.V2.SensitiveDataScanner {
    public func group(_ groupId: String) -> Datadog.Path.V2.SensitiveDataScanner.Group { .init(contract: contract, groupId: groupId) }
}

extension Datadog.Path.V2.SensitiveDataScanner.Group {
    public func get() async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerTargetGroupResponse { try await self.contract.v2.sensitiveDataScanner.groups.get(groupId: self.groupId) }
}
