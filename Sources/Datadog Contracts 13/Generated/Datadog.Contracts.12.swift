public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Test {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FlakyTestManagement: FlakyTestManagement.Interface, Sendable {
        public protocol Interface {
            var tests: DatadogContracts13.V2.Test.FlakyTestManagement.Tests { get }
        }
    }
}

extension DatadogContracts13.V2.Test.FlakyTestManagement: HTTP.Interface {}
