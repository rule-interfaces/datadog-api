public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_24
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comment: Comment.Interface, Sendable {
        public protocol Interface {
            func create(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Comment.Request.Create) async throws(Datadog.Failure) -> Datadog.TimelineResponse
            func replace(caseId: String, cellId: String, _ request: DatadogContracts5.V2.CasesValue.Comment.Request.Replace) async throws(Datadog.Failure)
            func delete(caseId: String, cellId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Comment: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.Comment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "comment"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Comment.Request.Create.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Comment.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cases"
        \.caseId
        "comment"
        \.cellId
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Comment.Request.Replace.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Comment.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("api/v2/cases/projects/{}/favorites")
        "api/v2/cases"
        \.caseId
        "comment"
        \.cellId
    }
}

extension DatadogContracts5.V2.CasesValue.Comment {
    public enum Request {}
}

extension DatadogContracts5.V2.CasesValue.Comment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseComment

        public init(data: Datadog.CaseComment) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Comment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseUpdateComment

        public init(data: Datadog.CaseUpdateComment) {
            self.data = data
        }
    }
}
