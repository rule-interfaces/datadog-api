public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts20.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stegadography: Stegadography.Interface, Sendable {
        public protocol Interface {
            var getWidgets: DatadogContracts20.V2.Stegadography.GetWidgets { get }
        }
    }
}

extension DatadogContracts20.V2.Stegadography: HTTP.Interface {}
