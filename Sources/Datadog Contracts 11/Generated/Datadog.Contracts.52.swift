public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SampleLogGeneration: SampleLogGeneration.Interface, Sendable {
        public protocol Interface {
            var subscriptions: DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration: HTTP.Interface {}
