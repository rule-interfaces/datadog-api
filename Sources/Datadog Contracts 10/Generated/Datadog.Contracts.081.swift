public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CasesValue: CasesValue.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.Security.Findings.CasesValue.Request.Create) async throws(Datadog.Failure) -> Datadog.FindingCaseResponseArray
            func delete(_ request: DatadogContracts10.V2.Security.Findings.CasesValue.Request.Delete) async throws(Datadog.Failure)
            func update(caseId: String, _ request: DatadogContracts10.V2.Security.Findings.CasesValue.Request.Update) async throws(Datadog.Failure) -> Datadog.FindingCaseResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.CasesValue: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.CasesValue.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/cases"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.CasesValue.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.CasesValue.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security/findings/cases"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.CasesValue.Request.Delete.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.CasesValue.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security/findings/cases"
        \.caseId
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.CasesValue.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.CasesValue {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Findings.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CreateCaseRequestData]

        public init(data: [Datadog.CreateCaseRequestData]) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DetachCaseRequestData?

        public init(data: Datadog.DetachCaseRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AttachCaseRequestData?

        public init(data: Datadog.AttachCaseRequestData? = nil) {
            self.data = data
        }
    }
}
