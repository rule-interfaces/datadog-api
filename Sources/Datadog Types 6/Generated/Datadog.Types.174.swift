public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLogGenerationBulkSubscriptionItemMeta: Hashable, Sendable, JSON.Coded {
        public var status: Int32
        public var error: String?

        public init(status: Int32, error: String? = nil) {
            self.status = status
            self.error = error
        }
    }
}
