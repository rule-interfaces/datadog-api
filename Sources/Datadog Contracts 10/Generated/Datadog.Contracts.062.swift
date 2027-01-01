public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Asm: Asm.Interface, Sendable {
        public protocol Interface {
            var services: DatadogContracts10.V2.Security.Asm.Services { get }
        }
    }
}

extension DatadogContracts10.V2.Security.Asm: HTTP.Interface {}
