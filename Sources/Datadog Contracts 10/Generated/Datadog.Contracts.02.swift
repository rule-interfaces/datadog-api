public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
public import Datadog_Types_21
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

extension DatadogContracts10.V2.Gpu.Benchmarks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var parts: DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts { get }
            func list(_ query: DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkDatasetsResponse
            func create(_ request: DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request.Create) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkDatasetResponse
            func get(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkDatasetResponse
            func delete(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func complete(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request.Complete
            ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkDatasetResponse
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets: HTTP.Interface {}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/gpu/benchmarks/datasets"
        HTTP.Query.form(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/gpu/benchmarks/datasets"
        HTTP.Body.json(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/gpu/benchmarks/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/gpu/benchmarks/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Complete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/gpu/benchmarks/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "complete"
        HTTP.Body.json(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request.Complete.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets {
    public enum Request {}
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?

        public init(pageLimit: Int64? = nil, pageOffset: Int64? = nil) {
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkDatasetCreateData

        public init(data: Datadog.GpuBenchmarkDatasetCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Complete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkDatasetCompleteData

        public init(data: Datadog.GpuBenchmarkDatasetCompleteData) {
            self.data = data
        }
    }
}
