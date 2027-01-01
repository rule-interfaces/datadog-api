public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BitsAi: BitsAi.Interface, Sendable {
        public protocol Interface {
            var investigations: DatadogContracts1.V2.BitsAi.Investigations { get }
        }
    }
}

extension DatadogContracts1.V2.BitsAi: HTTP.Interface {}
