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

extension DatadogContracts21.V2.Wif.Github {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IntakeMapping: IntakeMapping.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthIntakeMappingsResponse
            func create(_ request: DatadogContracts21.V2.Wif.Github.IntakeMapping.Request.Create) async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthIntakeMappingResponse
            func get(intakeMappingId: String) async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthIntakeMappingResponse
            func delete(intakeMappingId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts21.V2.Wif.Github.IntakeMapping: HTTP.Interface {}

extension DatadogContracts21.V2.Wif.Github.IntakeMapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/github/intake_mapping"
    }
}

extension DatadogContracts21.V2.Wif.Github.IntakeMapping.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/wif/github/intake_mapping"
        HTTP.Body.json(DatadogContracts21.V2.Wif.Github.IntakeMapping.Request.Create.self)
    }
}

extension DatadogContracts21.V2.Wif.Github.IntakeMapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/github/intake_mapping"
        \.intakeMappingId
    }
}

extension DatadogContracts21.V2.Wif.Github.IntakeMapping.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/wif/github/intake_mapping"
        \.intakeMappingId
    }
}

extension DatadogContracts21.V2.Wif.Github.IntakeMapping {
    public enum Request {}
}

extension DatadogContracts21.V2.Wif.Github.IntakeMapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GitHubCloudAuthIntakeMappingCreateData

        public init(data: Datadog.GitHubCloudAuthIntakeMappingCreateData) {
            self.data = data
        }
    }
}
