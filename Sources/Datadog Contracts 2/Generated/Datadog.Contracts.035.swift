public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.CodeCoverage.Commit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts2.V2.CodeCoverage.Commit.Summary.Request.Create) async throws(Datadog.Failure) -> Datadog.CoverageSummaryResponse
        }
    }
}

extension DatadogContracts2.V2.CodeCoverage.Commit.Summary: HTTP.Interface {}

extension DatadogContracts2.V2.CodeCoverage.Commit.Summary.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/code-coverage/commit/summary"
        HTTP.Body.json(DatadogContracts2.V2.CodeCoverage.Commit.Summary.Request.Create.self)
    }
}

extension DatadogContracts2.V2.CodeCoverage.Commit.Summary {
    public enum Request {}
}

extension DatadogContracts2.V2.CodeCoverage.Commit.Summary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CommitCoverageSummaryRequestData

        public init(data: Datadog.CommitCoverageSummaryRequestData) {
            self.data = data
        }
    }
}
