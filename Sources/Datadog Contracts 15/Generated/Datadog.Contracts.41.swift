public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts15.V2.ObsPipelines.Pipelines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts15.V2.ObsPipelines.Pipelines.Validate.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.ValidationResponse
        }
    }
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Validate: HTTP.Interface {}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Validate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/obs-pipelines/pipelines/validate"
        HTTP.Body.json(DatadogContracts15.V2.ObsPipelines.Pipelines.Validate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Validate {
    public enum RequestValues {}
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Validate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ObservabilityPipelineSpecData

        public init(data: Datadog.ObservabilityPipelineSpecData) {
            self.data = data
        }
    }
}
