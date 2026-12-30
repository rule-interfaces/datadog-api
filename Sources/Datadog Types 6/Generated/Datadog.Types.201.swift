public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleUppercaseTransformation: Hashable, Sendable, JSON.Coded {
        public var field: Datadog.RoutingRuleUppercaseTransformation.Field
        public let type: Datadog.RoutingRuleUppercaseTransformation.TypeValue

        public init(field: Datadog.RoutingRuleUppercaseTransformation.Field) {
            self.field = field
            self.type = .uppercase
        }

        private init(field: Datadog.RoutingRuleUppercaseTransformation.Field, type: Datadog.RoutingRuleUppercaseTransformation.TypeValue) {
            self.field = field
            self.type = type
        }
    }
}

extension Datadog.RoutingRuleUppercaseTransformation.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "title": .title
            case "description": .description
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .title: "title"
        case .description: "description"
        case .other(let value): value
        }
    }
}

extension Datadog.RoutingRuleUppercaseTransformation.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoutingRuleUppercaseTransformation {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case title
        case description
        case other(String)
    }
}

extension Datadog.RoutingRuleUppercaseTransformation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case uppercase
    }
}
