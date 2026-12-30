public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryCostUpsertRequestDataAttributesStrategyEvaluateGroupedByFiltersItems: Hashable, Sendable, JSON.Coded {
        public var condition: String
        public var tag: String
        public var value: String?
        public var values: [String]?

        public init(condition: String, tag: String, value: String? = nil, values: [String]? = nil) {
            self.condition = condition
            self.tag = tag
            self.value = value
            self.values = values
        }
    }
}
