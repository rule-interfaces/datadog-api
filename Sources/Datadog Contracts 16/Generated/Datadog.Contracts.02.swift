public import Datadog_Types
public import Datadog_Types_13
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SamlConfigurations: SamlConfigurations.Interface, Sendable {
        public protocol Interface {
            func update(_ request: DatadogContracts16.V2.Org.SamlConfigurations.Request.Update) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.Org.SamlConfigurations: HTTP.Interface {}

extension DatadogContracts16.V2.Org.SamlConfigurations.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/org/saml_configurations"
        HTTP.Body.json(DatadogContracts16.V2.Org.SamlConfigurations.Request.Update.self)
    }
}

extension DatadogContracts16.V2.Org.SamlConfigurations {
    public enum Request {}
}

extension DatadogContracts16.V2.Org.SamlConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgSAMLPreferencesData

        public init(data: Datadog.OrgSAMLPreferencesData) {
            self.data = data
        }
    }
}
