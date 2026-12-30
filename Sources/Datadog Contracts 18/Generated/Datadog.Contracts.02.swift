public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts18.V2.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var aggregate: DatadogContracts18.V2.Rum.Analytics.Aggregate { get }
        }
    }
}

extension DatadogContracts18.V2.Rum.Analytics: HTTP.Interface {}
