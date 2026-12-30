public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Csm: Csm.Interface, Sendable {
        public protocol Interface {
            var onboarding: DatadogContracts6.V2.Csm.Onboarding { get }
            var ownership: DatadogContracts6.V2.Csm.Ownership { get }
            var settings: DatadogContracts6.V2.Csm.Settings { get }
        }
    }
}

extension DatadogContracts6.V2.Csm: HTTP.Interface {}
