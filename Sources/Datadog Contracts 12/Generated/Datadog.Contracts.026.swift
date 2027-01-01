public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.StaticAnalysisSca {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Licenses: Licenses.Interface, Sendable {
        public protocol Interface {
            var list: DatadogContracts12.V2.StaticAnalysisSca.Licenses.List { get }
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysisSca.Licenses: HTTP.Interface {}
