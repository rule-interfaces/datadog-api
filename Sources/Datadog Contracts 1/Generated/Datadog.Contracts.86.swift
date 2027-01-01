public import Datadog_Types
public import Datadog_Types_22
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts1.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watchers: Watchers.Interface, Sendable {
        public protocol Interface {
            func list(caseId: String) async throws(Datadog.Failure) -> Datadog.CaseWatchersResponse
            func update(caseId: String, userUuid: String) async throws(Datadog.Failure)
            func delete(caseId: String, userUuid: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Watchers: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.Watchers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/cases/projects/{}", "api/v2/cases/views/{}")
        "api/v2/cases"
        \.caseId
        "watchers"
    }
}

extension DatadogContracts1.V2.CasesValue.Watchers.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v2/cases/projects/{}/favorites", "api/v2/cases/projects/{}/notification_rules", "api/v2/cases/projects/{}/rules", "api/v2/cases/types/{}/custom_attributes")
        "api/v2/cases"
        \.caseId
        "watchers"
        \.userUuid
    }
}

extension DatadogContracts1.V2.CasesValue.Watchers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("api/v2/cases/projects/{}/favorites")
        "api/v2/cases"
        \.caseId
        "watchers"
        \.userUuid
    }
}
