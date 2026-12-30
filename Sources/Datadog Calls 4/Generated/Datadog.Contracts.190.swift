public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.Rules.Health {
    public struct Batch: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Health {
    public var batch: Datadog.Path.V2.SecurityMonitoring.Rules.Health.Batch { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Health.Batch {
    public func create(data: Datadog.SecurityMonitoringRuleHealthBatchGetRequestData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHealthListResponse {
        try await self.contract.v2.securityMonitoring.rules.health.batch.create(DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Batch.Request.Create(data: data))
    }
}
