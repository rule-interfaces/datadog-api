public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: Datadog.AutomationRuleModifiedBy.TypeValue

        public init(id: String, name: String, type: Datadog.AutomationRuleModifiedBy.TypeValue) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Datadog.AutomationRuleModifiedBy.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension Datadog.AutomationRuleModifiedBy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case other(String)
    }
}
