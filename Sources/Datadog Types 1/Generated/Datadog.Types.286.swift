public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeEventCustomAttributesAuthor: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.ChangeEventCustomAttributesAuthor.TypeValue

        public init(name: String, type: Datadog.ChangeEventCustomAttributesAuthor.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Datadog.ChangeEventCustomAttributesAuthor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "system": .system
            case "api": .api
            case "automation": .automation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .system: "system"
        case .api: "api"
        case .automation: "automation"
        case .other(let value): value
        }
    }
}

extension Datadog.ChangeEventCustomAttributesAuthor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case api
        case automation
        case other(String)
    }
}
