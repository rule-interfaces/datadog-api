public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_22
public import IETF_RFC_9562

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public struct Proposal: Sendable {
        package let contract: DatadogContracts.API
        package let proposalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public func proposal(_ proposalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.SecurityMonitoring.Rules.Proposal { .init(contract: contract, proposalId: proposalId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Proposal {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleProposalResponse {
        try await self.contract.v2.securityMonitoring.rules.proposals.get(proposalId: self.proposalId)
    }
}
