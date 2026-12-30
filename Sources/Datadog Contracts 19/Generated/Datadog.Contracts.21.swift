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

extension DatadogContracts19.V2.SiemHistoricalDetections.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Histsignals: Histsignals.Interface, Sendable {
        public protocol Interface {
            func list(
                jobId: String,
                _ query: DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Histsignals.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsListResponse
        }
    }
}

extension DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Histsignals: HTTP.Interface {}

extension DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Histsignals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/siem-historical-detections/jobs"
        \.jobId
        "histsignals"
        HTTP.Query.form(DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Histsignals.Request.ListQuery.self)
    }
}

extension DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Histsignals {
    public enum Request {}
}

extension DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Histsignals.Request {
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
