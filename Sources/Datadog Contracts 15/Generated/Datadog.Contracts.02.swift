public import Byte
public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension DatadogContracts15.V2.ModelLabApi.Artifacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts15.V2.ModelLabApi.Artifacts.Content.Request.GetQuery) async throws(Datadog.Failure) -> [Byte]
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.Artifacts.Content: HTTP.Interface {}

extension DatadogContracts15.V2.ModelLabApi.Artifacts.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/artifacts/content"
        HTTP.Query.form(DatadogContracts15.V2.ModelLabApi.Artifacts.Content.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts15.V2.ModelLabApi.Artifacts.Content {
    public enum Request {}
}

extension DatadogContracts15.V2.ModelLabApi.Artifacts.Content.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var projectId: String
        public var artifactPath: String

        public init(projectId: String, artifactPath: String) {
            self.projectId = projectId
            self.artifactPath = artifactPath
        }
    }
}
