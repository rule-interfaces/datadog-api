public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateComponentRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var position: Int64
        public var type: Datadog.CreateComponentRequestDataAttributes.TypeValue
        public var components: [Datadog.CreateComponentRequestDataAttributesComponentsItems]?

        public init(name: String, position: Int64, type: Datadog.CreateComponentRequestDataAttributes.TypeValue, components: [Datadog.CreateComponentRequestDataAttributesComponentsItems]? = nil) {
            self.name = name
            self.position = position
            self.type = type
            self.components = components
        }
    }
}

extension Datadog.CreateComponentRequestDataAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "component": .component
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .component: "component"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateComponentRequestDataAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case component
        case group
        case other(String)
    }
}
