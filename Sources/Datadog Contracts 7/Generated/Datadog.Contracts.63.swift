public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ErrorTracking: ErrorTracking.Interface, Sendable {
        public protocol Interface {
            var ingestion: DatadogContracts7.V2.ErrorTracking.Ingestion { get }
            var issues: DatadogContracts7.V2.ErrorTracking.Issues { get }
        }
    }
}

extension DatadogContracts7.V2.ErrorTracking: HTTP.Interface {}
