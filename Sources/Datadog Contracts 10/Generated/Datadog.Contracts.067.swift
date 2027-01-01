public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeSecurity: CodeSecurity.Interface, Sendable {
        public protocol Interface {
            var iacCustomRules: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules { get }
        }
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity: HTTP.Interface {}
