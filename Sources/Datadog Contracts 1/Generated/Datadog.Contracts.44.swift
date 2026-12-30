public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Siem: Siem.Interface, Sendable {
        public protocol Interface {
            var entityRisks: DatadogContracts1.V2.Security.Siem.EntityRisks { get }
            var iocExplorer: DatadogContracts1.V2.Security.Siem.IocExplorer { get }
        }
    }
}

extension DatadogContracts1.V2.Security.Siem: HTTP.Interface {}
