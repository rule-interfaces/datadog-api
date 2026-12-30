public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLogGenerationBulkSubscriptionResultItem: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SampleLogGenerationSubscriptionAttributes
        public var id: String
        public var meta: Datadog.SampleLogGenerationBulkSubscriptionItemMeta
        public let type: Datadog.SampleLogGenerationBulkSubscriptionResultItem.TypeValue

        public init(attributes: Datadog.SampleLogGenerationSubscriptionAttributes, id: String, meta: Datadog.SampleLogGenerationBulkSubscriptionItemMeta) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = .subscriptions
        }

        private init(
            attributes: Datadog.SampleLogGenerationSubscriptionAttributes,
            id: String,
            meta: Datadog.SampleLogGenerationBulkSubscriptionItemMeta,
            type: Datadog.SampleLogGenerationBulkSubscriptionResultItem.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = type
        }
    }
}

extension Datadog.SampleLogGenerationBulkSubscriptionResultItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SampleLogGenerationBulkSubscriptionResultItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscriptions
    }
}
