public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts10.V2.Gpu.Benchmarks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sweeps: Sweeps.Interface, Sendable {
        public protocol Interface {
            var compare: DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare { get }
            func get(sweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkSweepResponse
            func cancel(sweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkSweepResponse
            func list(
                benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkSweepsResponse
            func create(
                benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.CreateHeaders,
                _ request: DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkSweepResponse
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps: HTTP.Interface {}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/gpu/benchmarks/sweeps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/gpu/benchmarks/sweeps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "cancel"
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/gpu/benchmarks/datasets/{}", "api/v2/gpu/benchmarks/runs/{}", "api/v2/gpu/benchmarks/sweeps/{}")
        "api/v2/gpu/benchmarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "sweeps"
        HTTP.Query.form(DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/gpu/benchmarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "sweeps"
        HTTP.Header.record(DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.CreateHeaders.self)
        HTTP.Body.json(DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps {
    public enum Request {}
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request {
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

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkSweepCreateData

        public init(data: Datadog.GpuBenchmarkSweepCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
