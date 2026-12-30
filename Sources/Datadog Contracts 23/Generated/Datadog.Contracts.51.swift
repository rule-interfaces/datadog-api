public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts23.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Synthetics: Synthetics.Interface, Sendable {
        public protocol Interface {
            var ci: DatadogContracts23.V1.Synthetics.Ci { get }
            var locations: DatadogContracts23.V1.Synthetics.Locations { get }
            var privateLocations: DatadogContracts23.V1.Synthetics.PrivateLocations { get }
            var settings: DatadogContracts23.V1.Synthetics.Settings { get }
            var tests: DatadogContracts23.V1.Synthetics.Tests { get }
            var variables: DatadogContracts23.V1.Synthetics.Variables { get }
        }
    }
}

extension DatadogContracts23.V1.Synthetics: HTTP.Interface {}
