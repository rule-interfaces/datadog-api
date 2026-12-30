public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.LlmObs.V2.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            var upload: DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload { get }
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V2.Datasets.Records: HTTP.Interface {}
