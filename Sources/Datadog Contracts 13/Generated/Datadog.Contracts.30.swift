public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts13.V2.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TemporaryGrantRequests: TemporaryGrantRequests.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts13.V2.Usage.TemporaryGrantRequests.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestListResponse
            func create(_ request: DatadogContracts13.V2.Usage.TemporaryGrantRequests.Request.Create) async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestResponse
            func get(requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestResponse
            func delete(requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Usage.TemporaryGrantRequests: HTTP.Interface {}

extension DatadogContracts13.V2.Usage.TemporaryGrantRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/temporary-grant-requests"
        HTTP.Query.form(DatadogContracts13.V2.Usage.TemporaryGrantRequests.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.Usage.TemporaryGrantRequests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/usage/temporary-grant-requests"
        HTTP.Body.json(DatadogContracts13.V2.Usage.TemporaryGrantRequests.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Usage.TemporaryGrantRequests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/temporary-grant-requests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts13.V2.Usage.TemporaryGrantRequests.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/usage/temporary-grant-requests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts13.V2.Usage.TemporaryGrantRequests {
    public enum Request {}
}

extension DatadogContracts13.V2.Usage.TemporaryGrantRequests.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[status]")
        public var filterStatus: DatadogContracts13.V2.Usage.TemporaryGrantRequests.Request.ListQuery.FilterStatus?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[cursor]")
        public var pageCursor: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            filterStatus: DatadogContracts13.V2.Usage.TemporaryGrantRequests.Request.ListQuery.FilterStatus? = nil,
            pageLimit: Int64? = nil,
            pageCursor: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.filterStatus = filterStatus
            self.pageLimit = pageLimit
            self.pageCursor = pageCursor
        }
    }
}

extension DatadogContracts13.V2.Usage.TemporaryGrantRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TemporaryGrantRequestCreateData

        public init(data: Datadog.TemporaryGrantRequestCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Usage.TemporaryGrantRequests.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts13.V2.Usage.TemporaryGrantRequests.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case pending
        case approved
        case denied
        case cancelled
    }
}
