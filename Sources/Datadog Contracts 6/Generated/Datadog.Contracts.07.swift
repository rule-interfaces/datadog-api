public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.CodeCoverage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Branch: Branch.Interface, Sendable {
        public protocol Interface {
            var summary: DatadogContracts6.V2.CodeCoverage.Branch.Summary { get }
        }
    }
}

extension DatadogContracts6.V2.CodeCoverage.Branch: HTTP.Interface {}
