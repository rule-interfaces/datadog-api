public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experimentation: Experimentation.Interface, Sendable {
        public protocol Interface {
            var analytics: DatadogContracts7.V2.LlmObs.V1.Experimentation.Analytics { get }
            var search: DatadogContracts7.V2.LlmObs.V1.Experimentation.Search { get }
            var simpleSearch: DatadogContracts7.V2.LlmObs.V1.Experimentation.SimpleSearch { get }
        }
    }
}

extension DatadogContracts7.V2.LlmObs.V1.Experimentation: HTTP.Interface {}
