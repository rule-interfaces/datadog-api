public import Coder
public import Datadog_Types
public import Datadog_Types_17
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

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parts: Parts.Interface, Sendable {
        public protocol Interface {
            func replace(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                part: Int64,
                _ request: DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkDatasetPartResponse
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts: HTTP.Interface {}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/gpu/benchmarks/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "parts"
        \.part
        HTTP.Body.multipart(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts.Request.Replace.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts {
    public enum Request {}
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Parts.Request.Replace {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {

        public init() {
        }
    }
}
