public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_15
public import Datadog_Types_8

extension Datadog.Path.V2.Security.Findings.Automation.TicketCreationRules {
    public struct Reorder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation.TicketCreationRules {
    public var reorder: Datadog.Path.V2.Security.Findings.Automation.TicketCreationRules.Reorder { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.TicketCreationRules.Reorder {
    public func callAsFunction(data: [Datadog.TicketCreationRuleReorderItem]) async throws(Datadog.Failure) -> Datadog.TicketCreationRuleReorderResponse {
        try await self.contract.v2.security.findings.automation.ticketCreationRules.reorder(
            DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Reorder.RequestValues.CallAsFunction(data: data)
        )
    }
}
