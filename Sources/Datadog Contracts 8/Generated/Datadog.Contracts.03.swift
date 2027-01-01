public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2.ModelLabApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            var content: DatadogContracts8.V2.ModelLabApi.Artifacts.Content { get }
        }
    }
}

extension DatadogContracts8.V2.ModelLabApi.Artifacts: HTTP.Interface {}
