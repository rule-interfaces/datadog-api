public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.CasesValue.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Incidents: Incidents.Interface, Sendable {
        public protocol Interface {
            func create(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Relationships.Incidents.Request.Create) async throws(Datadog.Failure) -> Datadog.CaseResponse
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Relationships.Incidents: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.Relationships.Incidents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "relationships/incidents"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Relationships.Incidents.Request.Create.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Relationships.Incidents {
    public enum Request {}
}

extension DatadogContracts5.V2.CasesValue.Relationships.Incidents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentRelationshipData

        public init(data: Datadog.IncidentRelationshipData) {
            self.data = data
        }
    }
}
