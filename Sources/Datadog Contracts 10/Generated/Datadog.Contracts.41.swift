public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CasesValue: CasesValue.Interface, Sendable {
        public protocol Interface {
            var page: DatadogContracts10.V2.Incidents.CasesValue.Page { get }
        }
    }
}

extension DatadogContracts10.V2.Incidents.CasesValue: HTTP.Interface {}
