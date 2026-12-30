public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeEventCustomAttributesChangedResource: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.ChangeEventCustomAttributesChangedResource.TypeValue

        public init(name: String, type: Datadog.ChangeEventCustomAttributesChangedResource.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Datadog.ChangeEventCustomAttributesChangedResource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "feature_flag": .featureFlag
            case "configuration": .configuration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .featureFlag: "feature_flag"
        case .configuration: "configuration"
        case .other(let value): value
        }
    }
}

extension Datadog.ChangeEventCustomAttributesChangedResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case featureFlag
        case configuration
        case other(String)
    }
}
