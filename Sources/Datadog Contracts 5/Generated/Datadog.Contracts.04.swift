public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Link: Link.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts5.V2.CasesValue.Link.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CaseLinksResponse
            func create(_ request: DatadogContracts5.V2.CasesValue.Link.Request.Create) async throws(Datadog.Failure) -> Datadog.CaseLinkResponse
            func delete(linkId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Link: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.Link.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/link"
        HTTP.Query.form(DatadogContracts5.V2.CasesValue.Link.Request.ListQuery.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Link.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/link"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Link.Request.Create.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Link.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cases/link"
        \.linkId
    }
}

extension DatadogContracts5.V2.CasesValue.Link {
    public enum Request {}
}

extension DatadogContracts5.V2.CasesValue.Link.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var entityType: String
        public var entityId: String
        public var relationship: String?

        public init(entityType: String, entityId: String, relationship: String? = nil) {
            self.entityType = entityType
            self.entityId = entityId
            self.relationship = relationship
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Link.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseLinkCreate

        public init(data: Datadog.CaseLinkCreate) {
            self.data = data
        }
    }
}
