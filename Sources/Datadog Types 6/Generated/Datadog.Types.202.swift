public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRulePrependTransformation: Hashable, Sendable, JSON.Coded {
        public var field: Datadog.RoutingRulePrependTransformation.Field
        public var string: String
        public let type: Datadog.RoutingRulePrependTransformation.TypeValue

        public init(field: Datadog.RoutingRulePrependTransformation.Field, string: String) {
            self.field = field
            self.string = string
            self.type = .prepend
        }

        private init(field: Datadog.RoutingRulePrependTransformation.Field, string: String, type: Datadog.RoutingRulePrependTransformation.TypeValue) {
            self.field = field
            self.string = string
            self.type = type
        }
    }
}

extension Datadog.RoutingRulePrependTransformation.Field {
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

extension Datadog.RoutingRulePrependTransformation.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoutingRulePrependTransformation {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case title
        case description
        case other(String)
    }
}

extension Datadog.RoutingRulePrependTransformation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prepend
    }
}
