public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            var incidents: DatadogContracts1.V2.CasesValue.Relationships.Incidents { get }
            var jiraIssues: DatadogContracts1.V2.CasesValue.Relationships.JiraIssues { get }
            var notebook: DatadogContracts1.V2.CasesValue.Relationships.Notebook { get }
            var project: DatadogContracts1.V2.CasesValue.Relationships.Project { get }
            var servicenowTickets: DatadogContracts1.V2.CasesValue.Relationships.ServicenowTickets { get }
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Relationships: HTTP.Interface {}
