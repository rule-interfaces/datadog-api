public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_22
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomAttributes: CustomAttributes.Interface, Sendable {
        public protocol Interface {
            func update(caseId: String, customAttributeKey: String, _ request: DatadogContracts1.V2.CasesValue.CustomAttributes.Request.Update) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func delete(caseId: String, customAttributeKey: String) async throws(Datadog.Failure) -> Datadog.CaseResponse
        }
    }
}

extension DatadogContracts1.V2.CasesValue.CustomAttributes: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.CustomAttributes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v2/cases/projects/{}/favorites", "api/v2/cases/projects/{}/notification_rules", "api/v2/cases/projects/{}/rules", "api/v2/cases/types/{}/custom_attributes")
        "api/v2/cases"
        \.caseId
        "custom_attributes"
        \.customAttributeKey
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.CustomAttributes.Request.Update.self)
    }
}

extension DatadogContracts1.V2.CasesValue.CustomAttributes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("api/v2/cases/projects/{}/favorites")
        "api/v2/cases"
        \.caseId
        "custom_attributes"
        \.customAttributeKey
    }
}

extension DatadogContracts1.V2.CasesValue.CustomAttributes {
    public enum Request {}
}

extension DatadogContracts1.V2.CasesValue.CustomAttributes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseUpdateCustomAttribute

        public init(data: Datadog.CaseUpdateCustomAttribute) {
            self.data = data
        }
    }
}
