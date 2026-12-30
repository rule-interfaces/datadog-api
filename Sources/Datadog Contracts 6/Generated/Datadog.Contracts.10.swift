public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts6.V2.CodeCoverage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts6.V2.CodeCoverage.Files.Request.Create) async throws(Datadog.Failure) -> Datadog.FilesCoverageResponse
        }
    }
}

extension DatadogContracts6.V2.CodeCoverage.Files: HTTP.Interface {}

extension DatadogContracts6.V2.CodeCoverage.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/code-coverage/files"
        HTTP.Body.json(DatadogContracts6.V2.CodeCoverage.Files.Request.Create.self)
    }
}

extension DatadogContracts6.V2.CodeCoverage.Files {
    public enum Request {}
}

extension DatadogContracts6.V2.CodeCoverage.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FilesCoverageRequestData

        public init(data: Datadog.FilesCoverageRequestData) {
            self.data = data
        }
    }
}
