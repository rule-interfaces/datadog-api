public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.LlmObs.V2.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            var upload: DatadogContracts7.V2.LlmObs.V2.Datasets.Records.Upload { get }
        }
    }
}

extension DatadogContracts7.V2.LlmObs.V2.Datasets.Records: HTTP.Interface {}
