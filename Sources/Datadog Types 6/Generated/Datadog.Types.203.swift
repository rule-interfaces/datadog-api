public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleReplaceTransformation: Hashable, Sendable, JSON.Coded {
        public var field: Datadog.RoutingRuleReplaceTransformation.Field
        public var string: String
        public let type: Datadog.RoutingRuleReplaceTransformation.TypeValue

        public init(field: Datadog.RoutingRuleReplaceTransformation.Field, string: String) {
            self.field = field
            self.string = string
            self.type = .replace
        }

        private init(field: Datadog.RoutingRuleReplaceTransformation.Field, string: String, type: Datadog.RoutingRuleReplaceTransformation.TypeValue) {
            self.field = field
            self.string = string
            self.type = type
        }
    }
}

extension Datadog.RoutingRuleReplaceTransformation.Field {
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

extension Datadog.RoutingRuleReplaceTransformation.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoutingRuleReplaceTransformation {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case title
        case description
        case other(String)
    }
}

extension Datadog.RoutingRuleReplaceTransformation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replace
    }
}
