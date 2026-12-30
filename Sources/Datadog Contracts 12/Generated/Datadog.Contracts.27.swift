public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jira: Jira.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts12.V2.Integration.Jira.Accounts { get }
            var issueTemplates: DatadogContracts12.V2.Integration.Jira.IssueTemplates { get }
        }
    }
}

extension DatadogContracts12.V2.Integration.Jira: HTTP.Interface {}
