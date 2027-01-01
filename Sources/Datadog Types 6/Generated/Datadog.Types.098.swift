public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsFilterRequestSortItems: Hashable, Sendable, JSON.Coded {
        public var order: String
        public var expression: String?

        public init(order: String, expression: String? = nil) {
            self.order = order
            self.expression = expression
        }
    }
}
