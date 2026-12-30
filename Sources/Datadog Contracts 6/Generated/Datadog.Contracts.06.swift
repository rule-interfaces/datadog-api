public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts6.V2.CodeCoverage.Branch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts6.V2.CodeCoverage.Branch.Summary.Request.Create) async throws(Datadog.Failure) -> Datadog.CoverageSummaryResponse
        }
    }
}

extension DatadogContracts6.V2.CodeCoverage.Branch.Summary: HTTP.Interface {}

extension DatadogContracts6.V2.CodeCoverage.Branch.Summary.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/code-coverage/branch/summary"
        HTTP.Body.json(DatadogContracts6.V2.CodeCoverage.Branch.Summary.Request.Create.self)
    }
}

extension DatadogContracts6.V2.CodeCoverage.Branch.Summary {
    public enum Request {}
}

extension DatadogContracts6.V2.CodeCoverage.Branch.Summary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.BranchCoverageSummaryRequestData

        public init(data: Datadog.BranchCoverageSummaryRequestData) {
            self.data = data
        }
    }
}
