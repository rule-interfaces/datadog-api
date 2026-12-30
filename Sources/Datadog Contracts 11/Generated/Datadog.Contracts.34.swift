public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.IntegrationInterfaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Twilio: Twilio.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts11.V2.IntegrationInterfaces.Twilio.Accounts { get }
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.Twilio: HTTP.Interface {}
