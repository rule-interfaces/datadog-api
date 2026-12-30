public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.Dem.Journeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suites: Suites.Interface, Sendable {
        public protocol Interface {
            var batch: DatadogContracts7.V2.Dem.Journeys.Suites.Batch { get }
        }
    }
}

extension DatadogContracts7.V2.Dem.Journeys.Suites: HTTP.Interface {}
