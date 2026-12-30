public import Datadog_Types
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Serverless: Serverless.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.CsmServerlessCoverageAnalysisResponse
        }
    }
}

extension DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.Serverless: HTTP.Interface {}

extension DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.Serverless.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/csm/onboarding/coverage_analysis/serverless"
    }
}
