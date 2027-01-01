public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleAggregatedDnsResponseDataAttributesGroupByItems: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: [String]?

        public init(key: String? = nil, value: [String]? = nil) {
            self.key = key
            self.value = value
        }
    }
}
