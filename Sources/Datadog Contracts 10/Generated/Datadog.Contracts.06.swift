public import Coder
import Coder_Macros
public import Datadog_Types
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts10.V2.Gpu.Benchmarks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var compare: DatadogContracts10.V2.Gpu.Benchmarks.Runs.Compare { get }
            var endpointConfig: DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig { get }
            var `import`: DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import { get }
            func get(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunResponse
            func cancel(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunResponse
            func list(
                benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Gpu.Benchmarks.Runs.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunsResponse
            func create(
                benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: DatadogContracts10.V2.Gpu.Benchmarks.Runs.Request.CreateHeaders
            ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunResponse
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs: HTTP.Interface {}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/gpu/benchmarks/runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/gpu/benchmarks/runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "cancel"
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/gpu/benchmarks/datasets/{}", "api/v2/gpu/benchmarks/runs/{}", "api/v2/gpu/benchmarks/sweeps/{}")
        "api/v2/gpu/benchmarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Query.form(DatadogContracts10.V2.Gpu.Benchmarks.Runs.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/gpu/benchmarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Header.record(DatadogContracts10.V2.Gpu.Benchmarks.Runs.Request.CreateHeaders.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs {
    public enum Request {}
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[sweep_id]")
        public var filterSweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?

        public init(filterSweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, pageLimit: Int64? = nil, pageOffset: Int64? = nil) {
            self.filterSweepId = filterSweepId
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
