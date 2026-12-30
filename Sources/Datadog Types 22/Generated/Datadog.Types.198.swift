public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansAggregateBucket: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SpansAggregateBucketAttributes?
        public var id: String?
        public var type: String?

        public init(attributes: Datadog.SpansAggregateBucketAttributes? = nil, id: String? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
