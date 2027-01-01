public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Browser: Browser.Interface, Sendable {
        public protocol Interface {
            var results: DatadogContracts12.V2.Synthetics.Tests.Browser.Results { get }
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Tests.Browser: HTTP.Interface {}
