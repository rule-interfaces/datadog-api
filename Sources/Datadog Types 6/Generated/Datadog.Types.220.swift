public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeyLink: Hashable, Sendable, JSON.Coded {
        public var column: Int64?
        public var id: String?
        public var source: String?
        public var target: String?
        public var value: Int64?

        public init(column: Int64? = nil, id: String? = nil, source: String? = nil, target: String? = nil, value: Int64? = nil) {
            self.column = column
            self.id = id
            self.source = source
            self.target = target
            self.value = value
        }
    }
}
