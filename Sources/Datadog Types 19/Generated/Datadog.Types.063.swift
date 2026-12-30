public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLogGenerationSubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SampleLogGenerationSubscriptionData]
        public var meta: Datadog.SampleLogGenerationSubscriptionsResponseMeta

        public init(data: [Datadog.SampleLogGenerationSubscriptionData], meta: Datadog.SampleLogGenerationSubscriptionsResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
