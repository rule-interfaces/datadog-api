public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V2.Login {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgConfigs: OrgConfigs.Interface, Sendable {
        public protocol Interface {
            var maxSessionDuration: DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration { get }
        }
    }
}

extension DatadogContracts14.V2.Login.OrgConfigs: HTTP.Interface {}
