public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.CasesValue.Types {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomAttributes: CustomAttributes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.CustomAttributeConfigsResponse
            func list(caseTypeId: String) async throws(Datadog.Failure) -> Datadog.CustomAttributeConfigsResponse
            func create(caseTypeId: String, _ request: DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Request.Create) async throws(Datadog.Failure) -> Datadog.CustomAttributeConfigResponse
            func update(
                caseTypeId: String,
                customAttributeId: String,
                _ request: DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.CustomAttributeConfigResponse
            func delete(caseTypeId: String, customAttributeId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Types.CustomAttributes: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.Types.CustomAttributes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/types/custom_attributes"
    }
}

extension DatadogContracts5.V2.CasesValue.Types.CustomAttributes.ListCaseTypeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/types"
        \.caseTypeId
        "custom_attributes"
    }
}

extension DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/types"
        \.caseTypeId
        "custom_attributes"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Request.Create.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cases/types"
        \.caseTypeId
        "custom_attributes"
        \.customAttributeId
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Request.Update.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cases/types"
        \.caseTypeId
        "custom_attributes"
        \.customAttributeId
    }
}

extension DatadogContracts5.V2.CasesValue.Types.CustomAttributes {
    public enum Request {}
}

extension DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomAttributeConfigCreate

        public init(data: Datadog.CustomAttributeConfigCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomAttributeConfigUpdate

        public init(data: Datadog.CustomAttributeConfigUpdate) {
            self.data = data
        }
    }
}
