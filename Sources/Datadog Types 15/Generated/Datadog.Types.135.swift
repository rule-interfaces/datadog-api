public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetIncludedUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var attributes: Datadog.WidgetIncludedUserAttributes?

        public init(id: String, type: String, attributes: Datadog.WidgetIncludedUserAttributes? = nil) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}
