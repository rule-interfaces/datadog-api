public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.Ci.TestOptimization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var policies: DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies { get }
            var service: DatadogContracts5.V2.Ci.TestOptimization.Settings.Service { get }
        }
    }
}

extension DatadogContracts5.V2.Ci.TestOptimization.Settings: HTTP.Interface {}
