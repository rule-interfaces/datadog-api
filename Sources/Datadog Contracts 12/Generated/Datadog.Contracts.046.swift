public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.StaticAnalysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var rules: DatadogContracts12.V2.StaticAnalysis.Secrets.Rules { get }
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Secrets: HTTP.Interface {}
