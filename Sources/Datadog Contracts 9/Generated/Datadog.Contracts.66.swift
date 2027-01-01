public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2.Replay {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Heatmap: Heatmap.Interface, Sendable {
        public protocol Interface {
            var snapshots: DatadogContracts9.V2.Replay.Heatmap.Snapshots { get }
        }
    }
}

extension DatadogContracts9.V2.Replay.Heatmap: HTTP.Interface {}
