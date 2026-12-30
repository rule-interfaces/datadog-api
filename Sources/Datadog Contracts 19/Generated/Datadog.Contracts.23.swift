public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SiemHistoricalDetections: SiemHistoricalDetections.Interface, Sendable {
        public protocol Interface {
            var histsignals: DatadogContracts19.V2.SiemHistoricalDetections.Histsignals { get }
            var jobs: DatadogContracts19.V2.SiemHistoricalDetections.Jobs { get }
        }
    }
}

extension DatadogContracts19.V2.SiemHistoricalDetections: HTTP.Interface {}
