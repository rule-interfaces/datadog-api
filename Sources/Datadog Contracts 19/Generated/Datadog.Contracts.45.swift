public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StaticAnalysisSca: StaticAnalysisSca.Interface, Sendable {
        public protocol Interface {
            var dependencies: DatadogContracts19.V2.StaticAnalysisSca.Dependencies { get }
            var licenses: DatadogContracts19.V2.StaticAnalysisSca.Licenses { get }
            var vulnerabilities: DatadogContracts19.V2.StaticAnalysisSca.Vulnerabilities { get }
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysisSca: HTTP.Interface {}
