public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Sourcemaps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceRepositoryInfo: ServiceRepositoryInfo.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts12.V2.Sourcemaps.ServiceRepositoryInfo.Request.Create) async throws(Datadog.Failure) -> Datadog.ServiceRepositoryInfoResponse
        }
    }
}

extension DatadogContracts12.V2.Sourcemaps.ServiceRepositoryInfo: HTTP.Interface {}

extension DatadogContracts12.V2.Sourcemaps.ServiceRepositoryInfo.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sourcemaps/service_repository_info"
        HTTP.Body.json(DatadogContracts12.V2.Sourcemaps.ServiceRepositoryInfo.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Sourcemaps.ServiceRepositoryInfo {
    public enum Request {}
}

extension DatadogContracts12.V2.Sourcemaps.ServiceRepositoryInfo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceRepositoryInfoRequestData

        public init(data: Datadog.ServiceRepositoryInfoRequestData) {
            self.data = data
        }
    }
}
