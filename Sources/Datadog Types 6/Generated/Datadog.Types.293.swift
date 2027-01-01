public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeyAggregatedNode: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var incomingValue: Int64?
        public var name: String?
        public var outgoingValue: Int64?
        public var type: String?
        public var value: Int64?

        public init(id: String? = nil, incomingValue: Int64? = nil, name: String? = nil, outgoingValue: Int64? = nil, type: String? = nil, value: Int64? = nil) {
            self.id = id
            self.incomingValue = incomingValue
            self.name = name
            self.outgoingValue = outgoingValue
            self.type = type
            self.value = value
        }
    }
}
