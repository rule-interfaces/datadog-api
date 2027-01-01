public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2.Dem.Journeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suites: Suites.Interface, Sendable {
        public protocol Interface {
            var batch: DatadogContracts3.V2.Dem.Journeys.Suites.Batch { get }
        }
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Suites: HTTP.Interface {}
