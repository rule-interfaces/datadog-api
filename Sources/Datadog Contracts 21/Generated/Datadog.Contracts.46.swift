public import Coder
public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_21
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts21.V2.Wif.Oidc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IntakeMapping: IntakeMapping.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthIntakeMappingsResponse
            func create(_ request: DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Request.Create) async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthIntakeMappingResponse
            func get(intakeMappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthIntakeMappingResponse
            func delete(intakeMappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts21.V2.Wif.Oidc.IntakeMapping: HTTP.Interface {}

extension DatadogContracts21.V2.Wif.Oidc.IntakeMapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/oidc/intake_mapping"
    }
}

extension DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/wif/oidc/intake_mapping"
        HTTP.Body.json(DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Request.Create.self)
    }
}

extension DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/oidc/intake_mapping"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/wif/oidc/intake_mapping"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts21.V2.Wif.Oidc.IntakeMapping {
    public enum Request {}
}

extension DatadogContracts21.V2.Wif.Oidc.IntakeMapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OIDCCloudAuthIntakeMappingCreateData

        public init(data: Datadog.OIDCCloudAuthIntakeMappingCreateData) {
            self.data = data
        }
    }
}
