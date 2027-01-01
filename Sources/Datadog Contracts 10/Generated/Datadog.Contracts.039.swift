import Coder_Macros
public import Datadog_Types
public import Datadog_Types_20
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Rum.Replay.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watchers: Watchers.Interface, Sendable {
        public protocol Interface {
            func list(sessionId: String, _ query: DatadogContracts10.V2.Rum.Replay.Sessions.Watchers.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.WatcherArray
        }
    }
}

extension DatadogContracts10.V2.Rum.Replay.Sessions.Watchers: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Replay.Sessions.Watchers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/replay/sessions"
        \.sessionId
        "watchers"
        HTTP.Query.form(DatadogContracts10.V2.Rum.Replay.Sessions.Watchers.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Rum.Replay.Sessions.Watchers {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Replay.Sessions.Watchers.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}
