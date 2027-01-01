public import Datadog_Calls_1
public import Datadog_Calls_2
public import Datadog_Contracts_10
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Rum.Replay.Session.View {
    public struct Segments: Sendable {
        package let contract: DatadogContracts.API
        package let sessionId: String
        package let viewId: String
    }
}

extension Datadog.Path.V2.Rum.Replay.Session.View {
    public var segments: Datadog.Path.V2.Rum.Replay.Session.View.Segments { .init(contract: contract, sessionId: sessionId, viewId: viewId) }
}

extension Datadog.Path.V2.Rum.Replay.Session.View.Segments {
    public func get(source: String? = nil, ts: Int64? = nil, maxListSize: Int64? = nil, paging: String? = nil) async throws(Datadog.Failure) {
        _ = try await self.contract.v2.rum.replay.sessions.views.segments.get(
            sessionId: self.sessionId,
            viewId: self.viewId,
            DatadogContracts10.V2.Rum.Replay.Sessions.Views.Segments.Request.GetQuery(source: source, ts: ts, maxListSize: maxListSize, paging: paging)
        )
    }

    public func getReply(
        source: String? = nil,
        ts: Int64? = nil,
        maxListSize: Int64? = nil,
        paging: String? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts10.V2.Rum.Replay.Sessions.Views.Segments.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v2.rum.replay.sessions.views.segments.get(
            sessionId: self.sessionId,
            viewId: self.viewId,
            DatadogContracts10.V2.Rum.Replay.Sessions.Views.Segments.Request.GetQuery(source: source, ts: ts, maxListSize: maxListSize, paging: paging)
        )
    }
}
