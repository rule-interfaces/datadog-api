public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Wif.Github {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonaMapping: PersonaMapping.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthPersonaMappingsResponse
            func create(_ request: DatadogContracts13.V2.Wif.Github.PersonaMapping.Request.Create) async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthPersonaMappingResponse
            func get(personaMappingId: String) async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthPersonaMappingResponse
            func delete(personaMappingId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Wif.Github.PersonaMapping: HTTP.Interface {}

extension DatadogContracts13.V2.Wif.Github.PersonaMapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/github/persona_mapping"
    }
}

extension DatadogContracts13.V2.Wif.Github.PersonaMapping.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/wif/github/persona_mapping"
        HTTP.Body.json(DatadogContracts13.V2.Wif.Github.PersonaMapping.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Wif.Github.PersonaMapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/github/persona_mapping"
        \.personaMappingId
    }
}

extension DatadogContracts13.V2.Wif.Github.PersonaMapping.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/wif/github/persona_mapping"
        \.personaMappingId
    }
}

extension DatadogContracts13.V2.Wif.Github.PersonaMapping {
    public enum Request {}
}

extension DatadogContracts13.V2.Wif.Github.PersonaMapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GitHubCloudAuthPersonaMappingCreateData

        public init(data: Datadog.GitHubCloudAuthPersonaMappingCreateData) {
            self.data = data
        }
    }
}
