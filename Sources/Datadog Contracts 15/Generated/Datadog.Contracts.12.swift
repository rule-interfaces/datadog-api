public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts15.V2.ModelLabApi.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            func list(runId: Int64, _ query: DatadogContracts15.V2.ModelLabApi.Runs.Artifacts.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ModelLabRunArtifactsResponse
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Artifacts: HTTP.Interface {}

extension DatadogContracts15.V2.ModelLabApi.Runs.Artifacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/runs"
        \.runId
        "artifacts"
        HTTP.Query.form(DatadogContracts15.V2.ModelLabApi.Runs.Artifacts.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Artifacts {
    public enum Request {}
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Artifacts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}
