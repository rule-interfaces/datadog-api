public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackfilledDegradationRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var updates: [Datadog.CreateBackfilledDegradationRequestDataAttributesUpdatesItems]

        public init(title: String, updates: [Datadog.CreateBackfilledDegradationRequestDataAttributesUpdatesItems]) {
            self.title = title
            self.updates = updates
        }
    }
}
