public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Wif.Terraform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonaMapping: PersonaMapping.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.TerraformCloudAuthPersonaMappingsResponse
            func create(_ request: DatadogContracts13.V2.Wif.Terraform.PersonaMapping.Request.Create) async throws(Datadog.Failure) -> Datadog.TerraformCloudAuthPersonaMappingResponse
            func get(personaMappingId: String) async throws(Datadog.Failure) -> Datadog.TerraformCloudAuthPersonaMappingResponse
            func delete(personaMappingId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Wif.Terraform.PersonaMapping: HTTP.Interface {}

extension DatadogContracts13.V2.Wif.Terraform.PersonaMapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/terraform/persona_mapping"
    }
}

extension DatadogContracts13.V2.Wif.Terraform.PersonaMapping.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/wif/terraform/persona_mapping"
        HTTP.Body.json(DatadogContracts13.V2.Wif.Terraform.PersonaMapping.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Wif.Terraform.PersonaMapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/terraform/persona_mapping"
        \.personaMappingId
    }
}

extension DatadogContracts13.V2.Wif.Terraform.PersonaMapping.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/wif/terraform/persona_mapping"
        \.personaMappingId
    }
}

extension DatadogContracts13.V2.Wif.Terraform.PersonaMapping {
    public enum Request {}
}

extension DatadogContracts13.V2.Wif.Terraform.PersonaMapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TerraformCloudAuthPersonaMappingCreateData

        public init(data: Datadog.TerraformCloudAuthPersonaMappingCreateData) {
            self.data = data
        }
    }
}
