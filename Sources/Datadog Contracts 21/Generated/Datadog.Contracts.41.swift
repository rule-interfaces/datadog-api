public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts21.V2.Wif.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonaMapping: PersonaMapping.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AWSCloudAuthPersonaMappingsResponse
            func create(_ request: DatadogContracts21.V2.Wif.Aws.PersonaMapping.Request.Create) async throws(Datadog.Failure) -> Datadog.AWSCloudAuthPersonaMappingResponse
            func get(personaMappingId: String) async throws(Datadog.Failure) -> Datadog.AWSCloudAuthPersonaMappingResponse
            func delete(personaMappingId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts21.V2.Wif.Aws.PersonaMapping: HTTP.Interface {}

extension DatadogContracts21.V2.Wif.Aws.PersonaMapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/aws/persona_mapping"
    }
}

extension DatadogContracts21.V2.Wif.Aws.PersonaMapping.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/wif/aws/persona_mapping"
        HTTP.Body.json(DatadogContracts21.V2.Wif.Aws.PersonaMapping.Request.Create.self)
    }
}

extension DatadogContracts21.V2.Wif.Aws.PersonaMapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/aws/persona_mapping"
        \.personaMappingId
    }
}

extension DatadogContracts21.V2.Wif.Aws.PersonaMapping.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/wif/aws/persona_mapping"
        \.personaMappingId
    }
}

extension DatadogContracts21.V2.Wif.Aws.PersonaMapping {
    public enum Request {}
}

extension DatadogContracts21.V2.Wif.Aws.PersonaMapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSCloudAuthPersonaMappingCreateData

        public init(data: Datadog.AWSCloudAuthPersonaMappingCreateData) {
            self.data = data
        }
    }
}
