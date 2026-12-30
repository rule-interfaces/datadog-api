public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeyRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var definition: Datadog.ProductAnalyticsSankeyDefinition
        public var search: Datadog.ProductAnalyticsSankeySearch
        public var time: Datadog.ProductAnalyticsSankeyTime

        public init(definition: Datadog.ProductAnalyticsSankeyDefinition, search: Datadog.ProductAnalyticsSankeySearch, time: Datadog.ProductAnalyticsSankeyTime) {
            self.definition = definition
            self.search = search
            self.time = time
        }
    }
}
