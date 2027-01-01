public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.IntegrationInterfaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snowflake: Snowflake.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts5.V2.IntegrationInterfaces.Snowflake.Accounts { get }
        }
    }
}

extension DatadogContracts5.V2.IntegrationInterfaces.Snowflake: HTTP.Interface {}
