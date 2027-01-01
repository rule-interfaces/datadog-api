public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.CodeCoverage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commit: Commit.Interface, Sendable {
        public protocol Interface {
            var summary: DatadogContracts2.V2.CodeCoverage.Commit.Summary { get }
        }
    }
}

extension DatadogContracts2.V2.CodeCoverage.Commit: HTTP.Interface {}
