public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Synthetics: Synthetics.Interface, Sendable {
        public protocol Interface {
            var apiMultistep: DatadogContracts12.V2.Synthetics.ApiMultistep { get }
            var downtimes: DatadogContracts12.V2.Synthetics.Downtimes { get }
            var settings: DatadogContracts12.V2.Synthetics.Settings { get }
            var suites: DatadogContracts12.V2.Synthetics.Suites { get }
            var tests: DatadogContracts12.V2.Synthetics.Tests { get }
            var variables: DatadogContracts12.V2.Synthetics.Variables { get }
        }
    }
}

extension DatadogContracts12.V2.Synthetics: HTTP.Interface {}
