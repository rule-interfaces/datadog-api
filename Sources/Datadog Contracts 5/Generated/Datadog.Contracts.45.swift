public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.Ci {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tests: Tests.Interface, Sendable {
        public protocol Interface {
            var analytics: DatadogContracts5.V2.Ci.Tests.Analytics { get }
            var events: DatadogContracts5.V2.Ci.Tests.Events { get }
        }
    }
}

extension DatadogContracts5.V2.Ci.Tests: HTTP.Interface {}
