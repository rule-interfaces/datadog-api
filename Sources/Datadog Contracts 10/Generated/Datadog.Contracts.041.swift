public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Rum.Replay {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var views: DatadogContracts10.V2.Rum.Replay.Sessions.Views { get }
            var watchers: DatadogContracts10.V2.Rum.Replay.Sessions.Watchers { get }
            var watches: DatadogContracts10.V2.Rum.Replay.Sessions.Watches { get }
        }
    }
}

extension DatadogContracts10.V2.Rum.Replay.Sessions: HTTP.Interface {}
