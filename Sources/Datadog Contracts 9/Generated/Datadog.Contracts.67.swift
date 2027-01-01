public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Replay: Replay.Interface, Sendable {
        public protocol Interface {
            var heatmap: DatadogContracts9.V2.Replay.Heatmap { get }
        }
    }
}

extension DatadogContracts9.V2.Replay: HTTP.Interface {}
