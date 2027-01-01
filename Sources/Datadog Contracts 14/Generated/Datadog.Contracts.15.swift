public import Datadog_Types
public import Datadog_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Integration.Aws.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> [Datadog.AWSLogsListServicesResponse]
            func create(_ request: DatadogContracts14.V1.Integration.Aws.Logs.Services.Request.Create) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs.Services: HTTP.Interface {}

extension DatadogContracts14.V1.Integration.Aws.Logs.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/aws/logs/services"
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/aws/logs/services"
        HTTP.Body.json(DatadogContracts14.V1.Integration.Aws.Logs.Services.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs.Services {
    public enum Request {}
}

extension DatadogContracts14.V1.Integration.Aws.Logs.Services.Request {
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
