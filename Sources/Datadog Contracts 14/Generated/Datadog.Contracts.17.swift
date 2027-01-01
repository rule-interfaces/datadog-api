public import Datadog_Types
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var checkAsync: DatadogContracts14.V1.Integration.Aws.Logs.CheckAsync { get }
            var services: DatadogContracts14.V1.Integration.Aws.Logs.Services { get }
            var servicesAsync: DatadogContracts14.V1.Integration.Aws.Logs.ServicesAsync { get }
            func list() async throws(Datadog.Failure) -> [Datadog.AWSLogsListResponse]
            func create(_ request: DatadogContracts14.V1.Integration.Aws.Logs.Request.Create) async throws(Datadog.Failure) -> JSON
            func delete(_ request: DatadogContracts14.V1.Integration.Aws.Logs.Request.Delete) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs: HTTP.Interface {}

extension DatadogContracts14.V1.Integration.Aws.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/aws/logs"
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/aws/logs"
        HTTP.Body.json(DatadogContracts14.V1.Integration.Aws.Logs.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/integration/aws/logs"
        HTTP.Body.json(DatadogContracts14.V1.Integration.Aws.Logs.Request.Delete.self)
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs {
    public enum Request {}
}

extension DatadogContracts14.V1.Integration.Aws.Logs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var lambdaArn: String

        public init(accountId: String, lambdaArn: String) {
            self.accountId = accountId
            self.lambdaArn = lambdaArn
        }
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var lambdaArn: String

        public init(accountId: String, lambdaArn: String) {
            self.accountId = accountId
            self.lambdaArn = lambdaArn
        }
    }
}
