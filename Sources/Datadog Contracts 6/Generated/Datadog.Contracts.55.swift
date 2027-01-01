public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var aws: DatadogContracts6.V2.Integration.Aws { get }
            var gcp: DatadogContracts6.V2.Integration.Gcp { get }
            var googleChat: DatadogContracts6.V2.Integration.GoogleChat { get }
            var jira: DatadogContracts6.V2.Integration.Jira { get }
            var msTeams: DatadogContracts6.V2.Integration.MsTeams { get }
            var oci: DatadogContracts6.V2.Integration.Oci { get }
            var opsgenie: DatadogContracts6.V2.Integration.Opsgenie { get }
            var servicenow: DatadogContracts6.V2.Integration.Servicenow { get }
            var slack: DatadogContracts6.V2.Integration.Slack { get }
            var statuspage: DatadogContracts6.V2.Integration.Statuspage { get }
            var webhooks: DatadogContracts6.V2.Integration.Webhooks { get }
        }
    }
}

extension DatadogContracts6.V2.Integration: HTTP.Interface {}
