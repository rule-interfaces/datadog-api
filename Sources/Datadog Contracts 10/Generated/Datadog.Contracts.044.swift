public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Replay: Replay.Interface, Sendable {
        public protocol Interface {
            var playlists: DatadogContracts10.V2.Rum.Replay.Playlists { get }
            var sessions: DatadogContracts10.V2.Rum.Replay.Sessions { get }
            var viewershipHistory: DatadogContracts10.V2.Rum.Replay.ViewershipHistory { get }
        }
    }
}

extension DatadogContracts10.V2.Rum.Replay: HTTP.Interface {}
