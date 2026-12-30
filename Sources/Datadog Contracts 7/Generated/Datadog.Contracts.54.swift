public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.ErrorTracking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ingestion: Ingestion.Interface, Sendable {
        public protocol Interface {
            var skipReasons: DatadogContracts7.V2.ErrorTracking.Ingestion.SkipReasons { get }
            var summary: DatadogContracts7.V2.ErrorTracking.Ingestion.Summary { get }
        }
    }
}

extension DatadogContracts7.V2.ErrorTracking.Ingestion: HTTP.Interface {}
