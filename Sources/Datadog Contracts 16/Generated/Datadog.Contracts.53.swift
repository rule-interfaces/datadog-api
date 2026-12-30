public import Datadog_Types
public import Datadog_Types_16
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProviderModels: ProviderModels.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.ProviderModels.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.AiGatewayDiscoveredModelListResponse
        }
    }
}

extension DatadogContracts16.V2.ProviderModels: HTTP.Interface {}

extension DatadogContracts16.V2.ProviderModels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/provider-models"
        HTTP.Query.form(DatadogContracts16.V2.ProviderModels.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.ProviderModels {
    public enum Request {}
}

extension DatadogContracts16.V2.ProviderModels.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var integrationType: String
        public var integrationAccountId: String
        public var projectId: String?
        public var location: String?
        public var bedrockRegion: String?
        public var foundryResourceId: String?

        public init(integrationType: String, integrationAccountId: String, projectId: String? = nil, location: String? = nil, bedrockRegion: String? = nil, foundryResourceId: String? = nil) {
            self.integrationType = integrationType
            self.integrationAccountId = integrationAccountId
            self.projectId = projectId
            self.location = location
            self.bedrockRegion = bedrockRegion
            self.foundryResourceId = foundryResourceId
        }
    }
}
