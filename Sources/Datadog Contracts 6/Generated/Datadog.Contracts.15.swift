public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ComplianceFindings: ComplianceFindings.Interface, Sendable {
        public protocol Interface {
            var ruleBasedView: DatadogContracts6.V2.ComplianceFindings.RuleBasedView { get }
        }
    }
}

extension DatadogContracts6.V2.ComplianceFindings: HTTP.Interface {}
