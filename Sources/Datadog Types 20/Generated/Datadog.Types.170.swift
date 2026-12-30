public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventCreateResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EventCreateResponseAttributes?
        public var type: String?

        public init(attributes: Datadog.EventCreateResponseAttributes? = nil, type: String? = nil) {
            self.attributes = attributes
            self.type = type
        }
    }
}
