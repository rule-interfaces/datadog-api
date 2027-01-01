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

extension DatadogContracts13.V2.Wif.Oidc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonaMapping: PersonaMapping.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthPersonaMappingsResponse
            func create(_ request: DatadogContracts13.V2.Wif.Oidc.PersonaMapping.Request.Create) async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthPersonaMappingResponse
            func get(personaMappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthPersonaMappingResponse
            func delete(personaMappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Wif.Oidc.PersonaMapping: HTTP.Interface {}

extension DatadogContracts13.V2.Wif.Oidc.PersonaMapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/oidc/persona_mapping"
    }
}

extension DatadogContracts13.V2.Wif.Oidc.PersonaMapping.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/wif/oidc/persona_mapping"
        HTTP.Body.json(DatadogContracts13.V2.Wif.Oidc.PersonaMapping.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Wif.Oidc.PersonaMapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/oidc/persona_mapping"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts13.V2.Wif.Oidc.PersonaMapping.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/wif/oidc/persona_mapping"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts13.V2.Wif.Oidc.PersonaMapping {
    public enum Request {}
}

extension DatadogContracts13.V2.Wif.Oidc.PersonaMapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OIDCCloudAuthPersonaMappingCreateData

        public init(data: Datadog.OIDCCloudAuthPersonaMappingCreateData) {
            self.data = data
        }
    }
}
