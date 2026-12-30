public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts18.V2.Rum.Replay.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            var segments: DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments { get }
        }
    }
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Views: HTTP.Interface {}
