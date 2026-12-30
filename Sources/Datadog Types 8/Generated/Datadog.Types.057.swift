public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBrowserVariable: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.SyntheticsBrowserVariable.TypeValue
        public var example: String?
        public var id: String?
        public var pattern: String?
        public var secure: Bool?

        public init(name: String, type: Datadog.SyntheticsBrowserVariable.TypeValue, example: String? = nil, id: String? = nil, pattern: String? = nil, secure: Bool? = nil) {
            self.name = name
            self.type = type
            self.example = example
            self.id = id
            self.pattern = pattern
            self.secure = secure
        }
    }
}

extension Datadog.SyntheticsBrowserVariable.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "element": .element
            case "email": .email
            case "global": .global
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .element: "element"
        case .email: "email"
        case .global: "global"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsBrowserVariable {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case element
        case email
        case global
        case text
        case other(String)
    }
}
