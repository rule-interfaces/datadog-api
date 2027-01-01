public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Synthetics: Synthetics.Interface, Sendable {
        public protocol Interface {
            var ci: DatadogContracts14.V1.Synthetics.Ci { get }
            var locations: DatadogContracts14.V1.Synthetics.Locations { get }
            var privateLocations: DatadogContracts14.V1.Synthetics.PrivateLocations { get }
            var settings: DatadogContracts14.V1.Synthetics.Settings { get }
            var tests: DatadogContracts14.V1.Synthetics.Tests { get }
            var variables: DatadogContracts14.V1.Synthetics.Variables { get }
        }
    }
}

extension DatadogContracts14.V1.Synthetics: HTTP.Interface {}
