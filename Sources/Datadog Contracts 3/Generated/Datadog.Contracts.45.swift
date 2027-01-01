public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ErrorTracking: ErrorTracking.Interface, Sendable {
        public protocol Interface {
            var ingestion: DatadogContracts3.V2.ErrorTracking.Ingestion { get }
            var issues: DatadogContracts3.V2.ErrorTracking.Issues { get }
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking: HTTP.Interface {}
