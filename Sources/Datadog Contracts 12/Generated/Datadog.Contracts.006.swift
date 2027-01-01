import Coder_Macros
public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_24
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

extension DatadogContracts12.V2.SiemHistoricalDetections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var signalConvert: DatadogContracts12.V2.SiemHistoricalDetections.Jobs.SignalConvert { get }
            var cancel: DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Cancel { get }
            var histsignals: DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Histsignals { get }
            func list(_ query: DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListHistoricalJobsResponse
            func create(_ request: DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Request.Create) async throws(Datadog.Failure) -> Datadog.JobCreateResponse
            func get(jobId: String) async throws(Datadog.Failure) -> Datadog.HistoricalJobResponse
            func delete(jobId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs: HTTP.Interface {}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/siem-historical-detections/jobs"
        HTTP.Query.form(DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/siem-historical-detections/jobs"
        HTTP.Body.json(DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Request.Create.self)
    }
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/siem-historical-detections/jobs"
        \.jobId
    }
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/siem-historical-detections/jobs"
        \.jobId
    }
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs {
    public enum Request {}
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        @Named("filter[query]")
        public var filterQuery: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filterQuery: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filterQuery = filterQuery
        }
    }
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RunHistoricalJobRequestData?

        @inline(never)
        public init(data: Datadog.RunHistoricalJobRequestData? = nil) {
            self.data = data
        }
    }
}
