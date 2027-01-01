public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statuspage: Statuspage.Interface, Sendable {
        public protocol Interface {
            var account: DatadogContracts6.V2.Integration.Statuspage.Account { get }
            var urlSettings: DatadogContracts6.V2.Integration.Statuspage.UrlSettings { get }
        }
    }
}

extension DatadogContracts6.V2.Integration.Statuspage: HTTP.Interface {}
