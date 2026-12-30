public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public struct BulkDelete: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public var bulkDelete: Datadog.Path.V2.SecurityMonitoring.Rules.BulkDelete { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.BulkDelete {
    public func delete(data: Datadog.SecurityMonitoringRuleBulkDeleteData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleBulkDeleteResponse {
        try await self.contract.v2.securityMonitoring.rules.bulkDelete.delete(DatadogContracts2.V2.SecurityMonitoring.Rules.BulkDelete.Request.Delete(data: data))
    }
}
