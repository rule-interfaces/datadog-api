import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Operations.Request.Create) async throws(Datadog.Failure) -> Datadog.TeamsOwnershipMappingBatchResponse
        }
    }
}

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Operations: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Operations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/config/teams-ownership/mappings/operations"
        HTTP.Body.json(DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Operations.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Operations {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Operations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("atomic:operations")
        public var atomicOperations: [Datadog.TeamsOwnershipMappingBatchOperation]

        public init(atomicOperations: [Datadog.TeamsOwnershipMappingBatchOperation]) {
            self.atomicOperations = atomicOperations
        }
    }
}
