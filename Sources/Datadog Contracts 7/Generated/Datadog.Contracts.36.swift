public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dem: Dem.Interface, Sendable {
        public protocol Interface {
            var journeys: DatadogContracts7.V2.Dem.Journeys { get }
        }
    }
}

extension DatadogContracts7.V2.Dem: HTTP.Interface {}
