public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateComponentRequestDataAttributesComponentsItems: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var position: Int64
        public let type: Datadog.CreateComponentRequestDataAttributesComponentsItems.TypeValue

        public init(name: String, position: Int64) {
            self.name = name
            self.position = position
            self.type = .component
        }

        private init(name: String, position: Int64, type: Datadog.CreateComponentRequestDataAttributesComponentsItems.TypeValue) {
            self.name = name
            self.position = position
            self.type = type
        }
    }
}

extension Datadog.CreateComponentRequestDataAttributesComponentsItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateComponentRequestDataAttributesComponentsItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case component
    }
}
