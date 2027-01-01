public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MsTeams: MsTeams.Interface, Sendable {
        public protocol Interface {
            var configuration: DatadogContracts6.V2.Integration.MsTeams.Configuration { get }
        }
    }
}

extension DatadogContracts6.V2.Integration.MsTeams: HTTP.Interface {}
