public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slo: Slo.Interface, Sendable {
        public protocol Interface {
            var report: DatadogContracts12.V2.Slo.Report { get }
            var status: DatadogContracts12.V2.Slo.Status { get }
        }
    }
}

extension DatadogContracts12.V2.Slo: HTTP.Interface {}
