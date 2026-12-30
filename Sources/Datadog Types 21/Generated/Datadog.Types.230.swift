public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageScheduledAction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.OnCallPageScheduledAction.TypeValue
        public var attributes: Datadog.OnCallPageScheduledActionAttributes?
        public var relationships: Datadog.OnCallPageScheduledActionRelationships?

        public init(id: String, attributes: Datadog.OnCallPageScheduledActionAttributes? = nil, relationships: Datadog.OnCallPageScheduledActionRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .scheduledActions
        }

        private init(
            id: String,
            type: Datadog.OnCallPageScheduledAction.TypeValue,
            attributes: Datadog.OnCallPageScheduledActionAttributes?,
            relationships: Datadog.OnCallPageScheduledActionRelationships?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.OnCallPageScheduledAction.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OnCallPageScheduledAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduledActions = "scheduled_actions"
    }
}
