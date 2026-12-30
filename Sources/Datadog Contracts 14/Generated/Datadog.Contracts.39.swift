public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagIndexingRuleExemptions: TagIndexingRuleExemptions.Interface, Sendable {
        public protocol Interface {
            func get(metricName: String) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleExemptionResponse
            func create(metricName: String, _ request: DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Request.Create) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleExemptionResponse
            func replace(
                metricName: String,
                _ request: DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleExemptionResponse
            func delete(metricName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v2/metrics/agent-filtering-rules/{}",
            "api/v2/metrics/derived-metrics/{}",
            "api/v2/metrics/historical-metrics-configurations/{}",
            "api/v2/metrics/server-filtering-rules/{}",
            "api/v2/metrics/tag-aggregation-rules/{}",
            "api/v2/metrics/tag-indexing-rules/{}"
        )
        "api/v2/metrics"
        \.metricName
        "tag-indexing-rule-exemptions"
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/metrics"
        \.metricName
        "tag-indexing-rule-exemptions"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("api/v2/metrics/agent-filtering-rules/{}", "api/v2/metrics/derived-metrics/{}", "api/v2/metrics/server-filtering-rules/{}", "api/v2/metrics/tag-indexing-rules/{}")
        "api/v2/metrics"
        \.metricName
        "tag-indexing-rule-exemptions"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Request.Replace.self)
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except(
            "api/v2/metrics/agent-filtering-rules/{}",
            "api/v2/metrics/derived-metrics/{}",
            "api/v2/metrics/historical-metrics-configurations/{}",
            "api/v2/metrics/server-filtering-rules/{}",
            "api/v2/metrics/tag-aggregation-rules/{}",
            "api/v2/metrics/tag-indexing-rules/{}"
        )
        "api/v2/metrics"
        \.metricName
        "tag-indexing-rule-exemptions"
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TagIndexingRuleExemptionCreateData

        public init(data: Datadog.TagIndexingRuleExemptionCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TagIndexingRuleExemptionUpdateData

        public init(data: Datadog.TagIndexingRuleExemptionUpdateData) {
            self.data = data
        }
    }
}
