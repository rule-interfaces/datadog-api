public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.Security.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Automation: Automation.Interface, Sendable {
        public protocol Interface {
            var defaultInboxRules: DatadogContracts1.V2.Security.Findings.Automation.DefaultInboxRules { get }
            var dueDateRules: DatadogContracts1.V2.Security.Findings.Automation.DueDateRules { get }
            var inboxRules: DatadogContracts1.V2.Security.Findings.Automation.InboxRules { get }
            var muteRules: DatadogContracts1.V2.Security.Findings.Automation.MuteRules { get }
            var severityModifierRules: DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules { get }
            var ticketCreationRules: DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules { get }
        }
    }
}

extension DatadogContracts1.V2.Security.Findings.Automation: HTTP.Interface {}
