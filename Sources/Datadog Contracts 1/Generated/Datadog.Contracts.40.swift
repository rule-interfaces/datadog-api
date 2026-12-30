public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.Security.Siem {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EntityRisks: EntityRisks.Interface, Sendable {
        public protocol Interface {
            var contributors: DatadogContracts1.V2.Security.Siem.EntityRisks.Contributors { get }
        }
    }
}

extension DatadogContracts1.V2.Security.Siem.EntityRisks: HTTP.Interface {}
