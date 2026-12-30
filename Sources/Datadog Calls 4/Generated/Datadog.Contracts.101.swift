public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct TicketCreationRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public var ticketCreationRules: Datadog.Path.V2.Security.Findings.Automation.TicketCreationRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.TicketCreationRules {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.TicketCreationRulesResponse {
        try await self.contract.v2.security.findings.automation.ticketCreationRules.list(
            DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }

    public func create(data: Datadog.TicketCreationRuleDataCreate) async throws(Datadog.Failure) -> Datadog.TicketCreationRuleResponse {
        try await self.contract.v2.security.findings.automation.ticketCreationRules.create(DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Request.Create(data: data))
    }
}
