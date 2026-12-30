public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityContextEntity: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EntityContextEntityAttributes
        public var id: String
        public var type: String

        public init(attributes: Datadog.EntityContextEntityAttributes, id: String, type: String) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
