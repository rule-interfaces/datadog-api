public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeCoverage: CodeCoverage.Interface, Sendable {
        public protocol Interface {
            var branch: DatadogContracts6.V2.CodeCoverage.Branch { get }
            var commit: DatadogContracts6.V2.CodeCoverage.Commit { get }
            var files: DatadogContracts6.V2.CodeCoverage.Files { get }
            var pr: DatadogContracts6.V2.CodeCoverage.Pr { get }
        }
    }
}

extension DatadogContracts6.V2.CodeCoverage: HTTP.Interface {}
