public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.IntegrationInterfaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TemporalCloudOpenmetrics: TemporalCloudOpenmetrics.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts { get }
        }
    }
}

extension DatadogContracts5.V2.IntegrationInterfaces.TemporalCloudOpenmetrics: HTTP.Interface {}
