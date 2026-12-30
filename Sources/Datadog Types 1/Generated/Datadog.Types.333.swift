public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeEventAttributesAuthor: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: Datadog.ChangeEventAttributesAuthor.TypeValue?

        public init(name: String? = nil, type: Datadog.ChangeEventAttributesAuthor.TypeValue? = nil) {
            self.name = name
            self.type = type
        }
    }
}

extension Datadog.ChangeEventAttributesAuthor.TypeValue {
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

extension Datadog.ChangeEventAttributesAuthor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case api
        case automation
        case other(String)
    }
}
