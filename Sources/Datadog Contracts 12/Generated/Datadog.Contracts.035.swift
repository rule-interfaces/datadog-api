public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.StaticAnalysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ai: Ai.Interface, Sendable {
        public protocol Interface {
            var memory: DatadogContracts12.V2.StaticAnalysis.Ai.Memory { get }
            var prompts: DatadogContracts12.V2.StaticAnalysis.Ai.Prompts { get }
            var rulesets: DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets { get }
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai: HTTP.Interface {}
