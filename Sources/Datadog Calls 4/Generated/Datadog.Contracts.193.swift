public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.Rules.Hygiene.Actions {
    public struct Batch: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Hygiene.Actions {
    public var batch: Datadog.Path.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch {
    public func create(data: Datadog.SecurityMonitoringRuleHygieneActionBatchRequestData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHygieneActionListResponse {
        try await self.contract.v2.securityMonitoring.rules.hygiene.actions.batch.create(DatadogContracts2.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch.Request.Create(data: data))
    }
}
