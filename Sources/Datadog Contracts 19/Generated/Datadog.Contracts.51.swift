public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2.StaticAnalysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ai: Ai.Interface, Sendable {
        public protocol Interface {
            var memory: DatadogContracts19.V2.StaticAnalysis.Ai.Memory { get }
            var prompts: DatadogContracts19.V2.StaticAnalysis.Ai.Prompts { get }
            var rulesets: DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets { get }
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Ai: HTTP.Interface {}
