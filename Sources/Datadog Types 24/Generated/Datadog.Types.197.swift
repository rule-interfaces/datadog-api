import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationResponseDefinition: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CustomDestinationResponseDefinition.TypeValue.customDestination)
        public let type: Datadog.CustomDestinationResponseDefinition.TypeValue
        public var attributes: Datadog.CustomDestinationResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.CustomDestinationResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .customDestination
        }

        private init(type: Datadog.CustomDestinationResponseDefinition.TypeValue, attributes: Datadog.CustomDestinationResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CustomDestinationResponseDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationResponseDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customDestination = "custom_destination"
    }
}
