public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2.StaticAnalysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var rules: DatadogContracts19.V2.StaticAnalysis.Secrets.Rules { get }
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Secrets: HTTP.Interface {}
