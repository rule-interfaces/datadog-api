public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var defaultLocations: DatadogContracts14.V1.Synthetics.Settings.DefaultLocations { get }
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Settings: HTTP.Interface {}
