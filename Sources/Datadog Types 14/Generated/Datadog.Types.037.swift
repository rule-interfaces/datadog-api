public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLogGenerationBulkSubscriptionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SampleLogGenerationBulkSubscriptionAttributes
        public let type: Datadog.SampleLogGenerationBulkSubscriptionData.TypeValue

        public init(attributes: Datadog.SampleLogGenerationBulkSubscriptionAttributes) {
            self.attributes = attributes
            self.type = .bulkSubscriptionRequests
        }

        private init(attributes: Datadog.SampleLogGenerationBulkSubscriptionAttributes, type: Datadog.SampleLogGenerationBulkSubscriptionData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SampleLogGenerationBulkSubscriptionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SampleLogGenerationBulkSubscriptionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bulkSubscriptionRequests = "bulk_subscription_requests"
    }
}
