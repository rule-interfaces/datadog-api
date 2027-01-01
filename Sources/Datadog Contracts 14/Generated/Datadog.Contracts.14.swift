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
    public struct CheckAsync: CheckAsync.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts14.V1.Integration.Aws.Logs.CheckAsync.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.AWSLogsAsyncResponse
        }
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs.CheckAsync: HTTP.Interface {}

extension DatadogContracts14.V1.Integration.Aws.Logs.CheckAsync.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/aws/logs/check_async"
        HTTP.Body.json(DatadogContracts14.V1.Integration.Aws.Logs.CheckAsync.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts14.V1.Integration.Aws.Logs.CheckAsync {
    public enum RequestValues {}
}

extension DatadogContracts14.V1.Integration.Aws.Logs.CheckAsync.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var lambdaArn: String

        public init(accountId: String, lambdaArn: String) {
            self.accountId = accountId
            self.lambdaArn = lambdaArn
        }
    }
}
