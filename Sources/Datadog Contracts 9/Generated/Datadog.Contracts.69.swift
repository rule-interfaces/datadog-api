public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2.Reporting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dataset: Dataset.Interface, Sendable {
        public protocol Interface {
            var schedules: DatadogContracts9.V2.Reporting.Dataset.Schedules { get }
        }
    }
}

extension DatadogContracts9.V2.Reporting.Dataset: HTTP.Interface {}
