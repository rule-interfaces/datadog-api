public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Types: Types.Interface, Sendable {
        public protocol Interface {
            var customAttributes: DatadogContracts5.V2.CasesValue.Types.CustomAttributes { get }
            func list() async throws(Datadog.Failure) -> Datadog.CaseTypesResponse
            func create(_ request: DatadogContracts5.V2.CasesValue.Types.Request.Create) async throws(Datadog.Failure) -> Datadog.CaseTypeResponse
            func replace(caseTypeId: String, _ request: DatadogContracts5.V2.CasesValue.Types.Request.Replace) async throws(Datadog.Failure) -> Datadog.CaseTypeResponse
            func delete(caseTypeId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Types: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.Types.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/types"
    }
}

extension DatadogContracts5.V2.CasesValue.Types.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/types"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Types.Request.Create.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Types.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cases/types"
        \.caseTypeId
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Types.Request.Replace.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Types.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cases/types"
        \.caseTypeId
    }
}

extension DatadogContracts5.V2.CasesValue.Types {
    public enum Request {}
}

extension DatadogContracts5.V2.CasesValue.Types.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseTypeCreate

        public init(data: Datadog.CaseTypeCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Types.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseTypeUpdate

        public init(data: Datadog.CaseTypeUpdate) {
            self.data = data
        }
    }
}
