public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts18.V2.Rum.Replay {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ViewershipHistory: ViewershipHistory.Interface, Sendable {
        public protocol Interface {
            var sessions: DatadogContracts18.V2.Rum.Replay.ViewershipHistory.Sessions { get }
        }
    }
}

extension DatadogContracts18.V2.Rum.Replay.ViewershipHistory: HTTP.Interface {}
