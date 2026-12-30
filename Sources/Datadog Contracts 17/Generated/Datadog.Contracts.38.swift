public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts17.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reporting: Reporting.Interface, Sendable {
        public protocol Interface {
            var dataset: DatadogContracts17.V2.Reporting.Dataset { get }
            var print: DatadogContracts17.V2.Reporting.Print { get }
            var schedule: DatadogContracts17.V2.Reporting.Schedule { get }
        }
    }
}

extension DatadogContracts17.V2.Reporting: HTTP.Interface {}
