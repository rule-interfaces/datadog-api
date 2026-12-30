public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts20.V2.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var onDemandConcurrencyCap: DatadogContracts20.V2.Synthetics.Settings.OnDemandConcurrencyCap { get }
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Settings: HTTP.Interface {}
