public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StaticAnalysis: StaticAnalysis.Interface, Sendable {
        public protocol Interface {
            var ai: DatadogContracts12.V2.StaticAnalysis.Ai { get }
            var codegen: DatadogContracts12.V2.StaticAnalysis.Codegen { get }
            var custom: DatadogContracts12.V2.StaticAnalysis.Custom { get }
            var defaultRulesets: DatadogContracts12.V2.StaticAnalysis.DefaultRulesets { get }
            var rulesets: DatadogContracts12.V2.StaticAnalysis.Rulesets { get }
            var secrets: DatadogContracts12.V2.StaticAnalysis.Secrets { get }
            var staticAnalysisServer: DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer { get }
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis: HTTP.Interface {}
