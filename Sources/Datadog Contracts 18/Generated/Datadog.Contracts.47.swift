public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SamlConfigurations: SamlConfigurations.Interface, Sendable {
        public protocol Interface {
            var idpMetadata: DatadogContracts18.V2.SamlConfigurations.IdpMetadata { get }
            func list() async throws(Datadog.Failure) -> Datadog.SAMLConfigurationsResponse
            func get(samlConfigUuid: String) async throws(Datadog.Failure) -> Datadog.SAMLConfigurationResponse
            func update(samlConfigUuid: String, _ request: DatadogContracts18.V2.SamlConfigurations.Request.Update) async throws(Datadog.Failure) -> Datadog.SAMLConfigurationResponse
        }
    }
}

extension DatadogContracts18.V2.SamlConfigurations: HTTP.Interface {}

extension DatadogContracts18.V2.SamlConfigurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/saml_configurations"
    }
}

extension DatadogContracts18.V2.SamlConfigurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/saml_configurations"
        \.samlConfigUuid
    }
}

extension DatadogContracts18.V2.SamlConfigurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/saml_configurations"
        \.samlConfigUuid
        HTTP.Body.json(DatadogContracts18.V2.SamlConfigurations.Request.Update.self)
    }
}

extension DatadogContracts18.V2.SamlConfigurations {
    public enum Request {}
}

extension DatadogContracts18.V2.SamlConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SAMLConfigurationUpdateData

        public init(data: Datadog.SAMLConfigurationUpdateData) {
            self.data = data
        }
    }
}
