public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesWidgetExpressionAlias: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var aliasName: String?

        public init(expression: String, aliasName: String? = nil) {
            self.expression = expression
            self.aliasName = aliasName
        }
    }
}
