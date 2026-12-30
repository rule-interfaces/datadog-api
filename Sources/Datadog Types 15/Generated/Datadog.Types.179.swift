public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct WidgetAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var definition: Datadog.WidgetDefinition
        public var isFavorited: Bool
        public var modifiedAt: String
        public var tags: [String]?

        public init(createdAt: String, definition: Datadog.WidgetDefinition, isFavorited: Bool, modifiedAt: String, tags: [String]? = nil) {
            self.createdAt = createdAt
            self.definition = definition
            self.isFavorited = isFavorited
            self.modifiedAt = modifiedAt
            self.tags = tags
        }
    }
}
