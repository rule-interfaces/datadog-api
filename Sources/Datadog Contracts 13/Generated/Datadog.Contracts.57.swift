import Coder_Macros
public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension DatadogContracts13.V2.LlmObs.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                projectId: String,
                datasetId: String,
                _ query: DatadogContracts13.V2.LlmObs.V1.Datasets.Export.RequestValues.CallAsFunctionQuery
            ) async throws(Datadog.Failure) -> String
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Export: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Export.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/llm-obs/v1/annotation-queues/{}/annotated-interactions/{}", "api/v2/llm-obs/v1/prompts/{}/versions/{}")
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        "export"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.Datasets.Export.RequestValues.CallAsFunctionQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Export {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Export.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        @Absent(DatadogContracts13.V2.LlmObs.V1.Datasets.Export.RequestValues.CallAsFunctionQuery.Format.csv)
        public let format: DatadogContracts13.V2.LlmObs.V1.Datasets.Export.RequestValues.CallAsFunctionQuery.Format
        public var version: Int64?

        public init(version: Int64? = nil) {
            self.version = version
            self.format = .csv
        }

        private init(format: DatadogContracts13.V2.LlmObs.V1.Datasets.Export.RequestValues.CallAsFunctionQuery.Format, version: Int64?) {
            self.format = format
            self.version = version
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Export.RequestValues.CallAsFunctionQuery.Format {
    public var description: String { rawValue }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Export.RequestValues.CallAsFunctionQuery {
    public enum Format: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case csv
    }
}
