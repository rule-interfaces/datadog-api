public import Datadog_Types
public import Datadog_Types_1
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.CasesValue.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notebook: Notebook.Interface, Sendable {
        public protocol Interface {
            func create(caseId: String, _ request: DatadogContracts1.V2.CasesValue.Relationships.Notebook.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Relationships.Notebook: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.Relationships.Notebook.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "relationships/notebook"
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Relationships.Notebook.Request.Create.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Relationships.Notebook {
    public enum Request {}
}

extension DatadogContracts1.V2.CasesValue.Relationships.Notebook.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseInvestigationNotebookCreateData

        public init(data: Datadog.CaseInvestigationNotebookCreateData) {
            self.data = data
        }
    }
}
