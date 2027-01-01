public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            var link: DatadogContracts5.V2.Incidents.Pages.Link { get }
        }
    }
}

extension DatadogContracts5.V2.Incidents.Pages: HTTP.Interface {}
