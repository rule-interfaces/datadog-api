public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2.StaticAnalysisSca {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vulnerabilities: Vulnerabilities.Interface, Sendable {
        public protocol Interface {
            var resolveVulnerableSymbols: DatadogContracts19.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols { get }
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysisSca.Vulnerabilities: HTTP.Interface {}
