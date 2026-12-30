public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationCreateRequestDefinition: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomDestinationCreateRequestAttributes
        public let type: Datadog.CustomDestinationCreateRequestDefinition.TypeValue

        public init(attributes: Datadog.CustomDestinationCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .customDestination
        }

        private init(attributes: Datadog.CustomDestinationCreateRequestAttributes, type: Datadog.CustomDestinationCreateRequestDefinition.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CustomDestinationCreateRequestDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationCreateRequestDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customDestination = "custom_destination"
    }
}
