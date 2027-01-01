public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentPacks: ContentPacks.Interface, Sendable {
        public protocol Interface {
            var states: DatadogContracts11.V2.SecurityMonitoring.ContentPacks.States { get }
            var activate: DatadogContracts11.V2.SecurityMonitoring.ContentPacks.Activate { get }
            var deactivate: DatadogContracts11.V2.SecurityMonitoring.ContentPacks.Deactivate { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.ContentPacks: HTTP.Interface {}
