public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts23.V1.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var defaultLocations: DatadogContracts23.V1.Synthetics.Settings.DefaultLocations { get }
        }
    }
}

extension DatadogContracts23.V1.Synthetics.Settings: HTTP.Interface {}
