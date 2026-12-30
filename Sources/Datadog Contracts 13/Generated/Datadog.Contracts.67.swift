public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.LlmObs.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var records: DatadogContracts13.V2.LlmObs.V2.Datasets.Records { get }
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V2.Datasets: HTTP.Interface {}
