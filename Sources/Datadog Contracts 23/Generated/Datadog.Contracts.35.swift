public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_8
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts23.V1.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrivateLocations: PrivateLocations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts23.V1.Synthetics.PrivateLocations.Request.Create) async throws(Datadog.Failure) -> Datadog.SyntheticsPrivateLocationCreationResponse
            func get(locationId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsPrivateLocation
            func replace(locationId: String, _ request: DatadogContracts23.V1.Synthetics.PrivateLocations.Request.Replace) async throws(Datadog.Failure) -> Datadog.SyntheticsPrivateLocation
            func delete(locationId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts23.V1.Synthetics.PrivateLocations: HTTP.Interface {}

extension DatadogContracts23.V1.Synthetics.PrivateLocations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/synthetics/private-locations"
        HTTP.Body.json(DatadogContracts23.V1.Synthetics.PrivateLocations.Request.Create.self)
    }
}

extension DatadogContracts23.V1.Synthetics.PrivateLocations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/private-locations"
        \.locationId
    }
}

extension DatadogContracts23.V1.Synthetics.PrivateLocations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/synthetics/private-locations"
        \.locationId
        HTTP.Body.json(DatadogContracts23.V1.Synthetics.PrivateLocations.Request.Replace.self)
    }
}

extension DatadogContracts23.V1.Synthetics.PrivateLocations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/synthetics/private-locations"
        \.locationId
    }
}

extension DatadogContracts23.V1.Synthetics.PrivateLocations {
    public enum Request {}
}

extension DatadogContracts23.V1.Synthetics.PrivateLocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var tags: [String]
        public var id: String?
        public var metadata: Datadog.SyntheticsPrivateLocationMetadata?
        public var secrets: Datadog.SyntheticsPrivateLocationSecrets?

        public init(
            description: String,
            name: String,
            tags: [String],
            id: String? = nil,
            metadata: Datadog.SyntheticsPrivateLocationMetadata? = nil,
            secrets: Datadog.SyntheticsPrivateLocationSecrets? = nil
        ) {
            self.description = description
            self.name = name
            self.tags = tags
            self.id = id
            self.metadata = metadata
            self.secrets = secrets
        }
    }
}

extension DatadogContracts23.V1.Synthetics.PrivateLocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var tags: [String]
        public var id: String?
        public var metadata: Datadog.SyntheticsPrivateLocationMetadata?
        public var secrets: Datadog.SyntheticsPrivateLocationSecrets?

        public init(
            description: String,
            name: String,
            tags: [String],
            id: String? = nil,
            metadata: Datadog.SyntheticsPrivateLocationMetadata? = nil,
            secrets: Datadog.SyntheticsPrivateLocationSecrets? = nil
        ) {
            self.description = description
            self.name = name
            self.tags = tags
            self.id = id
            self.metadata = metadata
            self.secrets = secrets
        }
    }
}
