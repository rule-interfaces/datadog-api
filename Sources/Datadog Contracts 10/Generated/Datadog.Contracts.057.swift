import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.SecurityEntities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RiskScores: RiskScores.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.SecurityEntities.RiskScores.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SecurityEntityRiskScoresResponse
            func get(entityId: String) async throws(Datadog.Failure) -> Datadog.SecurityEntityRiskScoreResponse
        }
    }
}

extension DatadogContracts10.V2.SecurityEntities.RiskScores: HTTP.Interface {}

extension DatadogContracts10.V2.SecurityEntities.RiskScores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security-entities/risk-scores"
        HTTP.Query.form(DatadogContracts10.V2.SecurityEntities.RiskScores.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.SecurityEntities.RiskScores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security-entities/risk-scores"
        \.entityId
    }
}

extension DatadogContracts10.V2.SecurityEntities.RiskScores {
    public enum Request {}
}

extension DatadogContracts10.V2.SecurityEntities.RiskScores.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var from: Int64?
        public var to: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[queryId]")
        public var pageQueryId: String?
        @Named("filter[sort]")
        public var filterSort: String?
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("entityType")
        public var entityType: [String]?

        public init(
            from: Int64? = nil,
            to: Int64? = nil,
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            pageQueryId: String? = nil,
            filterSort: String? = nil,
            filterQuery: String? = nil,
            entityType: [String]? = nil
        ) {
            self.from = from
            self.to = to
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.pageQueryId = pageQueryId
            self.filterSort = filterSort
            self.filterQuery = filterQuery
            self.entityType = entityType
        }
    }
}
