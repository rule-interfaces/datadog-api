public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.CasesValue.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func update(caseId: String, _ request: DatadogContracts1.V2.CasesValue.Relationships.Project.Request.Update) async throws(Datadog.Failure) -> Datadog.CaseResponse
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Relationships.Project: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.Relationships.Project.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/cases"
        \.caseId
        "relationships/project"
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Relationships.Project.Request.Update.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Relationships.Project {
    public enum Request {}
}

extension DatadogContracts1.V2.CasesValue.Relationships.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProjectRelationshipData

        public init(data: Datadog.ProjectRelationshipData) {
            self.data = data
        }
    }
}
