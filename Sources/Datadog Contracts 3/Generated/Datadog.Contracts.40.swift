import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts3.V2.ErrorTracking.Issues.Impact {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(issueId: String, _ query: DatadogContracts3.V2.ErrorTracking.Issues.Impact.Users.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.IssueImpactedUsersResponse
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Impact.Users: HTTP.Interface {}

extension DatadogContracts3.V2.ErrorTracking.Issues.Impact.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/error-tracking/issues"
        \.issueId
        "impact/users"
        HTTP.Query.form(DatadogContracts3.V2.ErrorTracking.Issues.Impact.Users.Request.GetQuery.self)
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Impact.Users {
    public enum Request {}
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Impact.Users.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[from]")
        public var filterFrom: Int64
        @Named("filter[to]")
        public var filterTo: Int64
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[segment_ids]")
        public var filterSegmentIds: Datadog.Joined<String>?
        @Named("filter[segment_names]")
        public var filterSegmentNames: Datadog.Joined<String>?
        @Named("filter[segment_only]")
        public var filterSegmentOnly: Bool?
        @Named("page[size]")
        public var pageSize: Int64?

        public init(
            filterFrom: Int64,
            filterTo: Int64,
            filterQuery: String? = nil,
            filterSegmentIds: Datadog.Joined<String>? = nil,
            filterSegmentNames: Datadog.Joined<String>? = nil,
            filterSegmentOnly: Bool? = nil,
            pageSize: Int64? = nil
        ) {
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.filterQuery = filterQuery
            self.filterSegmentIds = filterSegmentIds
            self.filterSegmentNames = filterSegmentNames
            self.filterSegmentOnly = filterSegmentOnly
            self.pageSize = pageSize
        }
    }
}
