public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Incidents.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Global: Global.Interface, Sendable {
        public protocol Interface {
            var incidentHandles: DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles { get }
            var settings: DatadogContracts10.V2.Incidents.Config.Global.Settings { get }
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global: HTTP.Interface {}
