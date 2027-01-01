public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Security.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Automation: Automation.Interface, Sendable {
        public protocol Interface {
            var defaultInboxRules: DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules { get }
            var dueDateRules: DatadogContracts10.V2.Security.Findings.Automation.DueDateRules { get }
            var inboxRules: DatadogContracts10.V2.Security.Findings.Automation.InboxRules { get }
            var muteRules: DatadogContracts10.V2.Security.Findings.Automation.MuteRules { get }
            var severityModifierRules: DatadogContracts10.V2.Security.Findings.Automation.SeverityModifierRules { get }
            var ticketCreationRules: DatadogContracts10.V2.Security.Findings.Automation.TicketCreationRules { get }
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation: HTTP.Interface {}
