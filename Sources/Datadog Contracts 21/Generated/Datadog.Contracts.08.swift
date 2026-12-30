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

extension DatadogContracts21.V2.Usage.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TemporaryGrantRequests: TemporaryGrantRequests.Interface, Sendable {
        public protocol Interface {
            var grant: DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Grant { get }
            func list(_ query: DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestListResponse
            func get(requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestResponse
            func decision(
                requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Request.Decision
            ) async throws(Datadog.Failure) -> Datadog.TemporaryGrantRequestResponse
        }
    }
}

extension DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests: HTTP.Interface {}

extension DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/admin/temporary-grant-requests"
        HTTP.Query.form(DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Request.ListQuery.self)
    }
}

extension DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/admin/temporary-grant-requests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Decision: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/usage/admin/temporary-grant-requests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "decision"
        HTTP.Body.json(DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Request.Decision.self)
    }
}

extension DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests {
    public enum Request {}
}

extension DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[status]")
        public var filterStatus: DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Request.ListQuery.FilterStatus?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[cursor]")
        public var pageCursor: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[requested_by_user_id]")
        public var filterRequestedByUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            filterStatus: DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Request.ListQuery.FilterStatus? = nil,
            pageLimit: Int64? = nil,
            pageCursor: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterRequestedByUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.filterStatus = filterStatus
            self.pageLimit = pageLimit
            self.pageCursor = pageCursor
            self.filterRequestedByUserId = filterRequestedByUserId
        }
    }
}

extension DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Decision: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TemporaryGrantRequestDecisionData

        public init(data: Datadog.TemporaryGrantRequestDecisionData) {
            self.data = data
        }
    }
}

extension DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts21.V2.Usage.Admin.TemporaryGrantRequests.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case pending
        case approved
        case denied
        case cancelled
    }
}
