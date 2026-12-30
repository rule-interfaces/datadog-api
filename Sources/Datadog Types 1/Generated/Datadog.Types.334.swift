public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeEventAttributesChangedResource: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: Datadog.ChangeEventAttributesChangedResource.TypeValue?

        public init(name: String? = nil, type: Datadog.ChangeEventAttributesChangedResource.TypeValue? = nil) {
            self.name = name
            self.type = type
        }
    }
}

extension Datadog.ChangeEventAttributesChangedResource.TypeValue {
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

extension Datadog.ChangeEventAttributesChangedResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case featureFlag
        case configuration
        case other(String)
    }
}
