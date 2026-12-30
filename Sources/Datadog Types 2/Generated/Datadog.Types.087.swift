public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributeConfigResourceAttributes: Hashable, Sendable, JSON.Coded {
        public var caseTypeId: String
        public var displayName: String
        public var isMulti: Bool
        public var key: String
        public var type: Datadog.CustomAttributeConfigResourceAttributes.TypeValue
        public var description: String?

        public init(caseTypeId: String, displayName: String, isMulti: Bool, key: String, type: Datadog.CustomAttributeConfigResourceAttributes.TypeValue, description: String? = nil) {
            self.caseTypeId = caseTypeId
            self.displayName = displayName
            self.isMulti = isMulti
            self.key = key
            self.type = type
            self.description = description
        }
    }
}

extension Datadog.CustomAttributeConfigResourceAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "URL": .url
            case "TEXT": .text
            case "NUMBER": .number
            case "SELECT": .select
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "URL"
        case .text: "TEXT"
        case .number: "NUMBER"
        case .select: "SELECT"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension Datadog.CustomAttributeConfigResourceAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case text
        case number
        case select
        case user
        case other(String)
    }
}
