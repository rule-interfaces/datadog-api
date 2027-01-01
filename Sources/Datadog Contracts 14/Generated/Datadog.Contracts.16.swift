public import Datadog_Types
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Integration.Aws.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServicesAsync: ServicesAsync.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts14.V1.Integration.Aws.Logs.ServicesAsync.Request.Create) async throws(Datadog.Failure) -> Datadog.AWSLogsAsyncResponse
        }
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs.ServicesAsync: HTTP.Interface {}

extension DatadogContracts14.V1.Integration.Aws.Logs.ServicesAsync.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/aws/logs/services_async"
        HTTP.Body.json(DatadogContracts14.V1.Integration.Aws.Logs.ServicesAsync.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs.ServicesAsync {
    public enum Request {}
}

extension DatadogContracts14.V1.Integration.Aws.Logs.ServicesAsync.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var services: [String]

        public init(accountId: String, services: [String]) {
            self.accountId = accountId
            self.services = services
        }
    }
}
