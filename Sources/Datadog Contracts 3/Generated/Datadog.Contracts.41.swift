import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts3.V2.ErrorTracking.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Impact: Impact.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts3.V2.ErrorTracking.Issues.Impact.Accounts { get }
            var users: DatadogContracts3.V2.ErrorTracking.Issues.Impact.Users { get }
            func get(issueId: String, _ query: DatadogContracts3.V2.ErrorTracking.Issues.Impact.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.IssueImpactResponse
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Impact: HTTP.Interface {}

extension DatadogContracts3.V2.ErrorTracking.Issues.Impact.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/error-tracking/issues"
        \.issueId
        "impact"
        HTTP.Query.form(DatadogContracts3.V2.ErrorTracking.Issues.Impact.Request.GetQuery.self)
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Impact {
    public enum Request {}
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Impact.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[from]")
        public var filterFrom: Int64
        @Named("filter[to]")
        public var filterTo: Int64

        public init(filterFrom: Int64, filterTo: Int64) {
            self.filterFrom = filterFrom
            self.filterTo = filterTo
        }
    }
}
