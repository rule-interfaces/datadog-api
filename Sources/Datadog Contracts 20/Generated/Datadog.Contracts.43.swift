public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts20.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Synthetics: Synthetics.Interface, Sendable {
        public protocol Interface {
            var apiMultistep: DatadogContracts20.V2.Synthetics.ApiMultistep { get }
            var downtimes: DatadogContracts20.V2.Synthetics.Downtimes { get }
            var settings: DatadogContracts20.V2.Synthetics.Settings { get }
            var suites: DatadogContracts20.V2.Synthetics.Suites { get }
            var tests: DatadogContracts20.V2.Synthetics.Tests { get }
            var variables: DatadogContracts20.V2.Synthetics.Variables { get }
        }
    }
}

extension DatadogContracts20.V2.Synthetics: HTTP.Interface {}
