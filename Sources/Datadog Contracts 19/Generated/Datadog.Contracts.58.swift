public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2.StaticAnalysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Custom: Custom.Interface, Sendable {
        public protocol Interface {
            var rulesets: DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets { get }
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Custom: HTTP.Interface {}
