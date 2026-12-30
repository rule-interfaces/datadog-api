public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLogGenerationSubscriptionCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SampleLogGenerationSubscriptionCreateAttributes
        public let type: Datadog.SampleLogGenerationSubscriptionCreateData.TypeValue

        public init(attributes: Datadog.SampleLogGenerationSubscriptionCreateAttributes) {
            self.attributes = attributes
            self.type = .subscriptionRequests
        }

        private init(attributes: Datadog.SampleLogGenerationSubscriptionCreateAttributes, type: Datadog.SampleLogGenerationSubscriptionCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SampleLogGenerationSubscriptionCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SampleLogGenerationSubscriptionCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscriptionRequests = "subscription_requests"
    }
}
