public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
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

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signals: Signals.Interface, Sendable {
        public protocol Interface {
            var bulk: DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk { get }
            var search: DatadogContracts11.V2.SecurityMonitoring.Signals.Search { get }
            var assignee: DatadogContracts11.V2.SecurityMonitoring.Signals.Assignee { get }
            var entities: DatadogContracts11.V2.SecurityMonitoring.Signals.Entities { get }
            var incidents: DatadogContracts11.V2.SecurityMonitoring.Signals.Incidents { get }
            var investigationQueries: DatadogContracts11.V2.SecurityMonitoring.Signals.InvestigationQueries { get }
            var state: DatadogContracts11.V2.SecurityMonitoring.Signals.State { get }
            var suggestedActions: DatadogContracts11.V2.SecurityMonitoring.Signals.SuggestedActions { get }
            var update: DatadogContracts11.V2.SecurityMonitoring.Signals.Update { get }
            func list(_ query: DatadogContracts11.V2.SecurityMonitoring.Signals.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsListResponse
            func get(signalId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/signals"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.Signals.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/signals"
        \.signalId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[from]")
        public var filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[to]")
        public var filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sort: String?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[limit]")
        public var pageLimit: Int32?

        public init(
            filterQuery: String? = nil,
            filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sort: String? = nil,
            pageCursor: String? = nil,
            pageLimit: Int32? = nil
        ) {
            self.filterQuery = filterQuery
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.sort = sort
            self.pageCursor = pageCursor
            self.pageLimit = pageLimit
        }
    }
}
