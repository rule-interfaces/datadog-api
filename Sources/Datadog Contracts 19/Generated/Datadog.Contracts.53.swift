public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2.StaticAnalysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Codegen: Codegen.Interface, Sendable {
        public protocol Interface {
            var rulesets: DatadogContracts19.V2.StaticAnalysis.Codegen.Rulesets { get }
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Codegen: HTTP.Interface {}
