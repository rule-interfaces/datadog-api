public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLogGenerationSubscriptionsResponseMeta: Hashable, Sendable, JSON.Coded {
        public var totalSubscriptions: Int32

        public init(totalSubscriptions: Int32) {
            self.totalSubscriptions = totalSubscriptions
        }
    }
}
