public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsConfigVariable: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.SyntheticsConfigVariable.TypeValue
        public var example: String?
        public var id: String?
        public var pattern: String?
        public var secure: Bool?

        public init(name: String, type: Datadog.SyntheticsConfigVariable.TypeValue, example: String? = nil, id: String? = nil, pattern: String? = nil, secure: Bool? = nil) {
            self.name = name
            self.type = type
            self.example = example
            self.id = id
            self.pattern = pattern
            self.secure = secure
        }
    }
}

extension Datadog.SyntheticsConfigVariable.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "text": .text
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .text: "text"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsConfigVariable {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case text
        case email
        case other(String)
    }
}
