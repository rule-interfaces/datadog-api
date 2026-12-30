public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventCreateResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EventCreateResponseAttributesAttributes?

        public init(attributes: Datadog.EventCreateResponseAttributesAttributes? = nil) {
            self.attributes = attributes
        }
    }
}
