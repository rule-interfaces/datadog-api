public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationUpdateRequestDefinition: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CustomDestinationUpdateRequestDefinition.TypeValue
        public var attributes: Datadog.CustomDestinationUpdateRequestAttributes?

        public init(id: String, attributes: Datadog.CustomDestinationUpdateRequestAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .customDestination
        }

        private init(id: String, type: Datadog.CustomDestinationUpdateRequestDefinition.TypeValue, attributes: Datadog.CustomDestinationUpdateRequestAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CustomDestinationUpdateRequestDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationUpdateRequestDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customDestination = "custom_destination"
    }
}
