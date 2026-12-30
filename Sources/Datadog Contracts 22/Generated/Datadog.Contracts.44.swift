public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogsQueries: LogsQueries.Interface, Sendable {
        public protocol Interface {
            var list: DatadogContracts22.V1.LogsQueries.List { get }
        }
    }
}

extension DatadogContracts22.V1.LogsQueries: HTTP.Interface {}
