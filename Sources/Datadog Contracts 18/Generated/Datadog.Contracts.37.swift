import Coder_Macros
public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension DatadogContracts18.V2.Rum.Replay.Sessions.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func get(
                sessionId: String,
                viewId: String,
                _ query: DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Request.GetQuery
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Reply.GetHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/replay/sessions"
        \.sessionId
        "views"
        \.viewId
        "segments"
        HTTP.Query.form(DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Reply.GetHeaders>, HTTP.Reply.Nothing>,
            Datadog.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Reply.GetHeaders.self), HTTP.Reply.Nothing()), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var source: String?
        public var ts: Int64?
        public var maxListSize: Int64?
        public var paging: String?

        public init(source: String? = nil, ts: Int64? = nil, maxListSize: Int64? = nil, paging: String? = nil) {
            self.source = source
            self.ts = ts
            self.maxListSize = maxListSize
            self.paging = paging
        }
    }
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments {
    public enum Reply {}
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xHasMoreSegmentsToFetch: Bool?
        public var xPaging: String?

        public init(xHasMoreSegmentsToFetch: Bool? = nil, xPaging: String? = nil) {
            self.xHasMoreSegmentsToFetch = xHasMoreSegmentsToFetch
            self.xPaging = xPaging
        }
    }
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Reply.GetHeaders {
    public static var names: [String] { ["X-Has-More-Segments-To-Fetch", "X-Paging"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xHasMoreSegmentsToFetch: values.xHasMoreSegmentsToFetch, xPaging: values.xPaging)
    }

    public var values: Values { .init(xHasMoreSegmentsToFetch: xHasMoreSegmentsToFetch, xPaging: xPaging) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Views.Segments.Reply.GetHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Has-More-Segments-To-Fetch")
        public var xHasMoreSegmentsToFetch: Bool?
        @Named("X-Paging")
        public var xPaging: String?

        public init(xHasMoreSegmentsToFetch: Bool? = nil, xPaging: String? = nil) {
            self.xHasMoreSegmentsToFetch = xHasMoreSegmentsToFetch
            self.xPaging = xPaging
        }
    }
}
