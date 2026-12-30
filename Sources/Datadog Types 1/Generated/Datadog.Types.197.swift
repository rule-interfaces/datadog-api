public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseAggregateGroup: Hashable, Sendable, JSON.Coded {
        public var group: String
        public var value: [Double]

        public init(group: String, value: [Double]) {
            self.group = group
            self.value = value
        }
    }
}
