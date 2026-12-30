public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeSecurity: CodeSecurity.Interface, Sendable {
        public protocol Interface {
            var iacCustomRules: DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules { get }
        }
    }
}

extension DatadogContracts1.V2.Security.CodeSecurity: HTTP.Interface {}
