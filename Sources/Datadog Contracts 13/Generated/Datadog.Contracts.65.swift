import Coder_Macros
public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface

extension DatadogContracts13.V2.LlmObs.V2.Datasets.Records {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                projectId: String,
                datasetId: String,
                _ query: DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.RequestValues.CallAsFunctionQuery,
                _ request: DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v2"
        \.projectId
        "datasets"
        \.datasetId
        "records/upload"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.multipart(DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var deduplicate: Bool?
        public var overwrite: Bool?
        public var tags: [String]?
        @Named("include[user_data]")
        public var includeUserData: Bool?

        public init(deduplicate: Bool? = nil, overwrite: Bool? = nil, tags: [String]? = nil, includeUserData: Bool? = nil) {
            self.deduplicate = deduplicate
            self.overwrite = overwrite
            self.tags = tags
            self.includeUserData = includeUserData
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.RequestValues {
    public struct CallAsFunction: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File?

        public init(file: HTTP.Body.Multipart.File? = nil) {
            self.file = file
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.RequestValues.CallAsFunction {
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

extension DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.RequestValues.CallAsFunction {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {

        public init() {
        }
    }
}
