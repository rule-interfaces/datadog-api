import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Scorecard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scorecards: Scorecards.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Scorecard.Scorecards.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListScorecardsResponse
        }
    }
}

extension DatadogContracts10.V2.Scorecard.Scorecards: HTTP.Interface {}

extension DatadogContracts10.V2.Scorecard.Scorecards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/scorecard/scorecards"
        HTTP.Query.form(DatadogContracts10.V2.Scorecard.Scorecards.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Scorecard.Scorecards {
    public enum Request {}
}

extension DatadogContracts10.V2.Scorecard.Scorecards.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("filter[scorecard][id]")
        public var filterScorecardId: String?
        @Named("filter[scorecard][name]")
        public var filterScorecardName: String?
        @Named("filter[scorecard][description]")
        public var filterScorecardDescription: String?

        public init(pageOffset: Int64? = nil, pageSize: Int64? = nil, filterScorecardId: String? = nil, filterScorecardName: String? = nil, filterScorecardDescription: String? = nil) {
            self.pageOffset = pageOffset
            self.pageSize = pageSize
            self.filterScorecardId = filterScorecardId
            self.filterScorecardName = filterScorecardName
            self.filterScorecardDescription = filterScorecardDescription
        }
    }
}
