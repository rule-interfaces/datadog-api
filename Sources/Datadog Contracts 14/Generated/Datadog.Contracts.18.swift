public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension DatadogContracts14.V2.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var search: DatadogContracts14.V2.Logs.Events.Search { get }
            func list(_ query: DatadogContracts14.V2.Logs.Events.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LogsListResponse
        }
    }
}

extension DatadogContracts14.V2.Logs.Events: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/events"
        HTTP.Query.form(DatadogContracts14.V2.Logs.Events.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Logs.Events {
    public enum Request {}
}

extension DatadogContracts14.V2.Logs.Events.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[indexes]")
        public var filterIndexes: Datadog.Joined<String>?
        @Named("filter[from]")
        public var filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[to]")
        public var filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[storage_tier]")
        public var filterStorageTier: DatadogContracts14.V2.Logs.Events.Request.ListQuery.FilterStorageTier?
        public var sort: String?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[limit]")
        public var pageLimit: Int32?

        public init(
            filterQuery: String? = nil,
            filterIndexes: Datadog.Joined<String>? = nil,
            filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterStorageTier: DatadogContracts14.V2.Logs.Events.Request.ListQuery.FilterStorageTier? = nil,
            sort: String? = nil,
            pageCursor: String? = nil,
            pageLimit: Int32? = nil
        ) {
            self.filterQuery = filterQuery
            self.filterIndexes = filterIndexes
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.filterStorageTier = filterStorageTier
            self.sort = sort
            self.pageCursor = pageCursor
            self.pageLimit = pageLimit
        }
    }
}

extension DatadogContracts14.V2.Logs.Events.Request.ListQuery.FilterStorageTier {
    public var description: String { rawValue }
}

extension DatadogContracts14.V2.Logs.Events.Request.ListQuery {
    public enum FilterStorageTier: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case indexes
        case onlineArchives = "online-archives"
        case flex
    }
}
