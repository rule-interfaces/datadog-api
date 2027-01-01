public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts10.V2.Rum.Replay.ViewershipHistory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Rum.Replay.ViewershipHistory.Sessions.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ViewershipHistorySessionArray
        }
    }
}

extension DatadogContracts10.V2.Rum.Replay.ViewershipHistory.Sessions: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Replay.ViewershipHistory.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/replay/viewership-history/sessions"
        HTTP.Query.form(DatadogContracts10.V2.Rum.Replay.ViewershipHistory.Sessions.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Rum.Replay.ViewershipHistory.Sessions {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Replay.ViewershipHistory.Sessions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[watched_at][start]")
        public var filterWatchedAtStart: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[created_by]")
        public var filterCreatedBy: String?
        @Named("filter[watched_at][end]")
        public var filterWatchedAtEnd: Int64?
        @Named("filter[session_ids]")
        public var filterSessionIds: String?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("filter[application_id]")
        public var filterApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            filterWatchedAtStart: Int64? = nil,
            pageNumber: Int64? = nil,
            filterCreatedBy: String? = nil,
            filterWatchedAtEnd: Int64? = nil,
            filterSessionIds: String? = nil,
            pageSize: Int64? = nil,
            filterApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.filterWatchedAtStart = filterWatchedAtStart
            self.pageNumber = pageNumber
            self.filterCreatedBy = filterCreatedBy
            self.filterWatchedAtEnd = filterWatchedAtEnd
            self.filterSessionIds = filterSessionIds
            self.pageSize = pageSize
            self.filterApplicationId = filterApplicationId
        }
    }
}
