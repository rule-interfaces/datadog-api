public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLogGenerationSubscriptionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SampleLogGenerationSubscriptionAttributes
        public var id: String
        public let type: Datadog.SampleLogGenerationSubscriptionData.TypeValue

        public init(attributes: Datadog.SampleLogGenerationSubscriptionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .subscriptions
        }

        private init(attributes: Datadog.SampleLogGenerationSubscriptionAttributes, id: String, type: Datadog.SampleLogGenerationSubscriptionData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SampleLogGenerationSubscriptionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SampleLogGenerationSubscriptionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscriptions
    }
}
