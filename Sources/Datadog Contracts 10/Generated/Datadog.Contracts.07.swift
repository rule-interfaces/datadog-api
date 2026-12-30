public import Coder
public import Datadog_Types
public import Datadog_Types_23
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
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compare: Compare.Interface, Sendable {
        public protocol Interface {
            func get(
                sweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkSweepComparisonResponse
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare: HTTP.Interface {}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/gpu/benchmarks/sweeps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "compare"
        HTTP.Query.form(DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare {
    public enum Request {}
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var with: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(with: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.with = with
        }
    }
}
