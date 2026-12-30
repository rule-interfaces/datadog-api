public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public struct Proposals: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public var proposals: Datadog.Path.V2.SecurityMonitoring.Rules.Proposals { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Proposals {
    public func create(data: Datadog.SecurityMonitoringRuleProposalStartRequestData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleProposalStartResponse {
        try await self.contract.v2.securityMonitoring.rules.proposals.create(DatadogContracts2.V2.SecurityMonitoring.Rules.Proposals.Request.Create(data: data))
    }
}
