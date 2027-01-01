public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Ci.Pipelines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var aggregate: DatadogContracts2.V2.Ci.Pipelines.Analytics.Aggregate { get }
        }
    }
}

extension DatadogContracts2.V2.Ci.Pipelines.Analytics: HTTP.Interface {}
