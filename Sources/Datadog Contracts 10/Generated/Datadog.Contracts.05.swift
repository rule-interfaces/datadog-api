public import Coder
public import Datadog_Types
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunResponse
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import: HTTP.Interface {}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/gpu/benchmarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs/import"
        HTTP.Body.multipart(DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import.RequestValues {
    public struct CallAsFunction: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File?

        public init(file: HTTP.Body.Multipart.File? = nil) {
            self.file = file
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import.RequestValues.CallAsFunction {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(file: files["file"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        return parts
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import.RequestValues.CallAsFunction {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {

        public init() {
        }
    }
}
