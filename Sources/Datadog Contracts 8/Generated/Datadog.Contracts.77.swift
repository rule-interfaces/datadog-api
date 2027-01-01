public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PostureManagement: PostureManagement.Interface, Sendable {
        public protocol Interface {
            var findings: DatadogContracts8.V2.PostureManagement.Findings { get }
        }
    }
}

extension DatadogContracts8.V2.PostureManagement: HTTP.Interface {}
