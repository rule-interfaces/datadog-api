public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2.ErrorTracking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ingestion: Ingestion.Interface, Sendable {
        public protocol Interface {
            var skipReasons: DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons { get }
            var summary: DatadogContracts3.V2.ErrorTracking.Ingestion.Summary { get }
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking.Ingestion: HTTP.Interface {}
