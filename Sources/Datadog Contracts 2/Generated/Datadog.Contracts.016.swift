public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Ci.TestOptimization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var policies: DatadogContracts2.V2.Ci.TestOptimization.Settings.Policies { get }
            var service: DatadogContracts2.V2.Ci.TestOptimization.Settings.Service { get }
        }
    }
}

extension DatadogContracts2.V2.Ci.TestOptimization.Settings: HTTP.Interface {}
