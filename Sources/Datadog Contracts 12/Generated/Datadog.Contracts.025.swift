public import Datadog_Types
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.StaticAnalysisSca.Licenses {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Datadog.Failure) -> Datadog.LicensesListResponse
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysisSca.Licenses.List: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysisSca.Licenses.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis-sca/licenses/list"
    }
}
