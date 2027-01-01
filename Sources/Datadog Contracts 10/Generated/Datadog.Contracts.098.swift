public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Security.Siem {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EntityRisks: EntityRisks.Interface, Sendable {
        public protocol Interface {
            var contributors: DatadogContracts10.V2.Security.Siem.EntityRisks.Contributors { get }
        }
    }
}

extension DatadogContracts10.V2.Security.Siem.EntityRisks: HTTP.Interface {}
