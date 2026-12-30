import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            var agentFilteringEntries: DatadogContracts14.V2.Metrics.AgentFilteringEntries { get }
            var agentFilteringRules: DatadogContracts14.V2.Metrics.AgentFilteringRules { get }
            var derivedMetrics: DatadogContracts14.V2.Metrics.DerivedMetrics { get }
            var filteringRules: DatadogContracts14.V2.Metrics.FilteringRules { get }
            var historicalMetricsConfigurations: DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations { get }
            var listTagIndexingRuleExemptions: DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions { get }
            var metadata: DatadogContracts14.V2.Metrics.Metadata { get }
            var serverFilteringEntries: DatadogContracts14.V2.Metrics.ServerFilteringEntries { get }
            var serverFilteringRules: DatadogContracts14.V2.Metrics.ServerFilteringRules { get }
            var tagAggregationEstimates: DatadogContracts14.V2.Metrics.TagAggregationEstimates { get }
            var tagAggregationRules: DatadogContracts14.V2.Metrics.TagAggregationRules { get }
            var tagIndexingRules: DatadogContracts14.V2.Metrics.TagIndexingRules { get }
            var activeConfigurations: DatadogContracts14.V2.Metrics.ActiveConfigurations { get }
            var allTags: DatadogContracts14.V2.Metrics.AllTags { get }
            var assets: DatadogContracts14.V2.Metrics.Assets { get }
            var estimate: DatadogContracts14.V2.Metrics.Estimate { get }
            var tagCardinalities: DatadogContracts14.V2.Metrics.TagCardinalities { get }
            var tagIndexingRuleExemptions: DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions { get }
            var tags: DatadogContracts14.V2.Metrics.Tags { get }
            var volumes: DatadogContracts14.V2.Metrics.Volumes { get }
            func list(_ query: DatadogContracts14.V2.Metrics.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MetricsAndMetricTagConfigurationsResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[configured]")
        public var filterConfigured: Bool?
        @Named("filter[is_configurable]")
        public var filterIsConfigurable: Bool?
        @Named("filter[is_custom]")
        public var filterIsCustom: Bool?
        @Named("filter[tags_configured]")
        public var filterTagsConfigured: String?
        @Named("filter[metric_type]")
        public var filterMetricType: DatadogContracts14.V2.Metrics.Request.ListQuery.FilterMetricType?
        @Named("filter[include_percentiles]")
        public var filterIncludePercentiles: Bool?
        @Named("filter[queried]")
        public var filterQueried: Bool?
        @Named("filter[queried][window][seconds]")
        public var filterQueriedWindowSeconds: Int64?
        @Named("filter[tags]")
        public var filterTags: String?
        @Named("filter[related_assets]")
        public var filterRelatedAssets: Bool?
        @Named("filter[metrics.id]")
        public var filterMetricsId: String?
        @Named("filter[historical_metrics]")
        public var filterHistoricalMetrics: Bool?
        public var include: String?
        public var sort: String?
        @Named("window[seconds]")
        public var windowSeconds: Int64?
        @Named("page[size]")
        public var pageSize: Int32?
        @Named("page[cursor]")
        public var pageCursor: String?

        public init(
            filterConfigured: Bool? = nil,
            filterIsConfigurable: Bool? = nil,
            filterIsCustom: Bool? = nil,
            filterTagsConfigured: String? = nil,
            filterMetricType: DatadogContracts14.V2.Metrics.Request.ListQuery.FilterMetricType? = nil,
            filterIncludePercentiles: Bool? = nil,
            filterQueried: Bool? = nil,
            filterQueriedWindowSeconds: Int64? = nil,
            filterTags: String? = nil,
            filterRelatedAssets: Bool? = nil,
            filterMetricsId: String? = nil,
            filterHistoricalMetrics: Bool? = nil,
            include: String? = nil,
            sort: String? = nil,
            windowSeconds: Int64? = nil,
            pageSize: Int32? = nil,
            pageCursor: String? = nil
        ) {
            self.filterConfigured = filterConfigured
            self.filterIsConfigurable = filterIsConfigurable
            self.filterIsCustom = filterIsCustom
            self.filterTagsConfigured = filterTagsConfigured
            self.filterMetricType = filterMetricType
            self.filterIncludePercentiles = filterIncludePercentiles
            self.filterQueried = filterQueried
            self.filterQueriedWindowSeconds = filterQueriedWindowSeconds
            self.filterTags = filterTags
            self.filterRelatedAssets = filterRelatedAssets
            self.filterMetricsId = filterMetricsId
            self.filterHistoricalMetrics = filterHistoricalMetrics
            self.include = include
            self.sort = sort
            self.windowSeconds = windowSeconds
            self.pageSize = pageSize
            self.pageCursor = pageCursor
        }
    }
}

extension DatadogContracts14.V2.Metrics.Request.ListQuery.FilterMetricType {
    public var description: String { rawValue }
}

extension DatadogContracts14.V2.Metrics.Request.ListQuery {
    public enum FilterMetricType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case nonDistribution = "non_distribution"
        case distribution
        case exponentialHistogram = "exponential_histogram"
        case explicitHistogram = "explicit_histogram"
    }
}
