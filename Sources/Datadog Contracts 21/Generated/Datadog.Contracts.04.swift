public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts21.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            var flakyTestManagement: DatadogContracts21.V2.Test.FlakyTestManagement { get }
        }
    }
}

extension DatadogContracts21.V2.Test: HTTP.Interface {}
