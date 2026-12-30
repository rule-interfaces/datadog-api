public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts10.V2.Gpu {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Benchmarks: Benchmarks.Interface, Sendable {
        public protocol Interface {
            var datasets: DatadogContracts10.V2.Gpu.Benchmarks.Datasets { get }
            var runs: DatadogContracts10.V2.Gpu.Benchmarks.Runs { get }
            var sweeps: DatadogContracts10.V2.Gpu.Benchmarks.Sweeps { get }
            var testConnection: DatadogContracts10.V2.Gpu.Benchmarks.TestConnection { get }
            func list(_ query: DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.GpuBenchmarksResponse
            func create(_ request: DatadogContracts10.V2.Gpu.Benchmarks.Request.Create) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkResponse
            func get(benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkResponse
            func update(
                benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Gpu.Benchmarks.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkResponse
            func delete(benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks: HTTP.Interface {}

extension DatadogContracts10.V2.Gpu.Benchmarks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/gpu/benchmarks"
        HTTP.Query.form(DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/gpu/benchmarks"
        HTTP.Body.json(DatadogContracts10.V2.Gpu.Benchmarks.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/gpu/benchmarks/datasets")
        "api/v2/gpu/benchmarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/gpu/benchmarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts10.V2.Gpu.Benchmarks.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/gpu/benchmarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks {
    public enum Request {}
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[name]")
        public var filterName: String?
        @Named("filter[deployment.source]")
        public var filterDeploymentSource: DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery.FilterDeploymentSource?
        @Named("filter[deployment.tag_key]")
        public var filterDeploymentTagKey: DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery.FilterDeploymentTagKey?
        @Named("filter[deployment.name]")
        public var filterDeploymentName: String?
        @Named("filter[deployment.env]")
        public var filterDeploymentEnv: String?
        @Named("filter[deployment.namespace]")
        public var filterDeploymentNamespace: String?
        @Named("filter[deployment.datacenter]")
        public var filterDeploymentDatacenter: String?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?

        public init(
            filterName: String? = nil,
            filterDeploymentSource: DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery.FilterDeploymentSource? = nil,
            filterDeploymentTagKey: DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery.FilterDeploymentTagKey? = nil,
            filterDeploymentName: String? = nil,
            filterDeploymentEnv: String? = nil,
            filterDeploymentNamespace: String? = nil,
            filterDeploymentDatacenter: String? = nil,
            pageLimit: Int64? = nil,
            pageOffset: Int64? = nil
        ) {
            self.filterName = filterName
            self.filterDeploymentSource = filterDeploymentSource
            self.filterDeploymentTagKey = filterDeploymentTagKey
            self.filterDeploymentName = filterDeploymentName
            self.filterDeploymentEnv = filterDeploymentEnv
            self.filterDeploymentNamespace = filterDeploymentNamespace
            self.filterDeploymentDatacenter = filterDeploymentDatacenter
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkCreateData

        public init(data: Datadog.GpuBenchmarkCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkUpdateData

        @inline(never)
        public init(data: Datadog.GpuBenchmarkUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery.FilterDeploymentSource {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery.FilterDeploymentTagKey {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery {
    public enum FilterDeploymentSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case dynamo
        case vllm
        case sglang
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery {
    public enum FilterDeploymentTagKey: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case dynamoGraphDeployment = "dynamo_graph_deployment"
        case app
        case service
    }
}
