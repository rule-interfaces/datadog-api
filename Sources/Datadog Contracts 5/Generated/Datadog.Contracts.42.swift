public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.Ci.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var aggregate: DatadogContracts5.V2.Ci.Tests.Analytics.Aggregate { get }
        }
    }
}

extension DatadogContracts5.V2.Ci.Tests.Analytics: HTTP.Interface {}
