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
    public struct IntakeMapping: IntakeMapping.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AWSCloudAuthIntakeMappingsResponse
            func create(_ request: DatadogContracts21.V2.Wif.Aws.IntakeMapping.Request.Create) async throws(Datadog.Failure) -> Datadog.AWSCloudAuthIntakeMappingResponse
            func get(intakeMappingId: String) async throws(Datadog.Failure) -> Datadog.AWSCloudAuthIntakeMappingResponse
            func update(intakeMappingId: String, _ request: DatadogContracts21.V2.Wif.Aws.IntakeMapping.Request.Update) async throws(Datadog.Failure) -> Datadog.AWSCloudAuthIntakeMappingResponse
            func delete(intakeMappingId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts21.V2.Wif.Aws.IntakeMapping: HTTP.Interface {}

extension DatadogContracts21.V2.Wif.Aws.IntakeMapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/aws/intake_mapping"
    }
}

extension DatadogContracts21.V2.Wif.Aws.IntakeMapping.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/wif/aws/intake_mapping"
        HTTP.Body.json(DatadogContracts21.V2.Wif.Aws.IntakeMapping.Request.Create.self)
    }
}

extension DatadogContracts21.V2.Wif.Aws.IntakeMapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/wif/aws/intake_mapping"
        \.intakeMappingId
    }
}

extension DatadogContracts21.V2.Wif.Aws.IntakeMapping.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/wif/aws/intake_mapping"
        \.intakeMappingId
        HTTP.Body.json(DatadogContracts21.V2.Wif.Aws.IntakeMapping.Request.Update.self)
    }
}

extension DatadogContracts21.V2.Wif.Aws.IntakeMapping.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/wif/aws/intake_mapping"
        \.intakeMappingId
    }
}

extension DatadogContracts21.V2.Wif.Aws.IntakeMapping {
    public enum Request {}
}

extension DatadogContracts21.V2.Wif.Aws.IntakeMapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSCloudAuthIntakeMappingCreateData

        public init(data: Datadog.AWSCloudAuthIntakeMappingCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts21.V2.Wif.Aws.IntakeMapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSCloudAuthIntakeMappingUpdateData

        public init(data: Datadog.AWSCloudAuthIntakeMappingUpdateData) {
            self.data = data
        }
    }
}
