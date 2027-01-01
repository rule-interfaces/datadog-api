public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataObservability: DataObservability.Interface, Sendable {
        public protocol Interface {
            var monitors: DatadogContracts2.V2.DataObservability.Monitors { get }
        }
    }
}

extension DatadogContracts2.V2.DataObservability: HTTP.Interface {}
