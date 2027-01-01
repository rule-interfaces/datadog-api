public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThreatIntel: ThreatIntel.Interface, Sendable {
        public protocol Interface {
            var stix: DatadogContracts10.V2.Security.ThreatIntel.Stix { get }
        }
    }
}

extension DatadogContracts10.V2.Security.ThreatIntel: HTTP.Interface {}
