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
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.ErrorTracking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            var search: DatadogContracts3.V2.ErrorTracking.Issues.Search { get }
            var assignee: DatadogContracts3.V2.ErrorTracking.Issues.Assignee { get }
            var impact: DatadogContracts3.V2.ErrorTracking.Issues.Impact { get }
            var state: DatadogContracts3.V2.ErrorTracking.Issues.State { get }
            var teamOwners: DatadogContracts3.V2.ErrorTracking.Issues.TeamOwners { get }
            func get(issueId: String, _ query: DatadogContracts3.V2.ErrorTracking.Issues.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.IssueResponse
            func snooze(issueId: String, _ request: DatadogContracts3.V2.ErrorTracking.Issues.Request.Snooze) async throws(Datadog.Failure) -> Datadog.IssueResponse
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues: HTTP.Interface {}

extension DatadogContracts3.V2.ErrorTracking.Issues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/error-tracking/issues"
        \.issueId
        HTTP.Query.form(DatadogContracts3.V2.ErrorTracking.Issues.Request.GetQuery.self)
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Snooze: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/error-tracking/issues"
        \.issueId
        "snooze"
        HTTP.Body.json(DatadogContracts3.V2.ErrorTracking.Issues.Request.Snooze.self)
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues {
    public enum Request {}
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<DatadogContracts3.V2.ErrorTracking.Issues.Request.GetQuery.Include>?
        @Named("filter[samples.biases]")
        public var filterSamplesBiases: Datadog.Joined<DatadogContracts3.V2.ErrorTracking.Issues.Request.GetQuery.FilterSamplesBiases>?

        public init(
            include: Datadog.Joined<DatadogContracts3.V2.ErrorTracking.Issues.Request.GetQuery.Include>? = nil,
            filterSamplesBiases: Datadog.Joined<DatadogContracts3.V2.ErrorTracking.Issues.Request.GetQuery.FilterSamplesBiases>? = nil
        ) {
            self.include = include
            self.filterSamplesBiases = filterSamplesBiases
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snooze: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IssueSnoozeRequestData

        public init(data: Datadog.IssueSnoozeRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Request.GetQuery.FilterSamplesBiases {
    public var description: String { rawValue }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case assignee
        case bitsInvestigation = "bits_investigation"
        case `case`
        case lifecycle
        case pullRequests = "pull_requests"
        case samples
        case teamOwners = "team_owners"
        case watches
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Request.GetQuery {
    public enum FilterSamplesBiases: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case latest
        case gitMetadata = "git_metadata"
        case trace
        case sessionReplay = "session_replay"
        case exceptionReplay = "exception_replay"
    }
}
