public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deletion: Deletion.Interface, Sendable {
        public protocol Interface {
            var data: DatadogContracts3.V2.Deletion.Data { get }
            var requests: DatadogContracts3.V2.Deletion.Requests { get }
        }
    }
}

extension DatadogContracts3.V2.Deletion: HTTP.Interface {}
