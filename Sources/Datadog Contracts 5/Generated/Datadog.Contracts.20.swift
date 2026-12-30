public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            var incidents: DatadogContracts5.V2.CasesValue.Relationships.Incidents { get }
            var jiraIssues: DatadogContracts5.V2.CasesValue.Relationships.JiraIssues { get }
            var notebook: DatadogContracts5.V2.CasesValue.Relationships.Notebook { get }
            var project: DatadogContracts5.V2.CasesValue.Relationships.Project { get }
            var servicenowTickets: DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets { get }
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Relationships: HTTP.Interface {}
