public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Login: Login.Interface, Sendable {
        public protocol Interface {
            var orgConfigs: DatadogContracts14.V2.Login.OrgConfigs { get }
        }
    }
}

extension DatadogContracts14.V2.Login: HTTP.Interface {}
