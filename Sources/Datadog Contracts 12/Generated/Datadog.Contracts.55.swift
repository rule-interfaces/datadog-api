public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integration: Integration.Interface, Sendable {
        public protocol Interface {
            var aws: DatadogContracts12.V2.Integration.Aws { get }
            var gcp: DatadogContracts12.V2.Integration.Gcp { get }
            var googleChat: DatadogContracts12.V2.Integration.GoogleChat { get }
            var jira: DatadogContracts12.V2.Integration.Jira { get }
            var msTeams: DatadogContracts12.V2.Integration.MsTeams { get }
            var oci: DatadogContracts12.V2.Integration.Oci { get }
            var opsgenie: DatadogContracts12.V2.Integration.Opsgenie { get }
            var servicenow: DatadogContracts12.V2.Integration.Servicenow { get }
            var slack: DatadogContracts12.V2.Integration.Slack { get }
            var statuspage: DatadogContracts12.V2.Integration.Statuspage { get }
            var webhooks: DatadogContracts12.V2.Integration.Webhooks { get }
        }
    }
}

extension DatadogContracts12.V2.Integration: HTTP.Interface {}
