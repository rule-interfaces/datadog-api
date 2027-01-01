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

extension DatadogContracts12.V2.Tags.Enrichment {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValidateQuery: ValidateQuery.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts12.V2.Tags.Enrichment.ValidateQuery.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.RulesValidateQueryResponse
        }
    }
}

extension DatadogContracts12.V2.Tags.Enrichment.ValidateQuery: HTTP.Interface {}

extension DatadogContracts12.V2.Tags.Enrichment.ValidateQuery.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tags/enrichment/validate-query"
        HTTP.Body.json(DatadogContracts12.V2.Tags.Enrichment.ValidateQuery.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.Tags.Enrichment.ValidateQuery {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.Tags.Enrichment.ValidateQuery.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RulesValidateQueryRequestData?

        public init(data: Datadog.RulesValidateQueryRequestData? = nil) {
            self.data = data
        }
    }
}
