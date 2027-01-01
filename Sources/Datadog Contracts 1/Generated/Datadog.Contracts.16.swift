public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.AgentlessScanning.Ondemand {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aws: Aws.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AwsOnDemandListResponse
            func create(_ request: DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.Request.Create) async throws(Datadog.Failure) -> Datadog.AwsOnDemandResponse
            func get(taskId: String) async throws(Datadog.Failure) -> Datadog.AwsOnDemandResponse
        }
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws: HTTP.Interface {}

extension DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agentless_scanning/ondemand/aws"
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/agentless_scanning/ondemand/aws"
        HTTP.Body.json(DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.Request.Create.self)
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agentless_scanning/ondemand/aws"
        \.taskId
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws {
    public enum Request {}
}

extension DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AwsOnDemandCreateData

        public init(data: Datadog.AwsOnDemandCreateData) {
            self.data = data
        }
    }
}
