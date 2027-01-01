public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleAppendTransformation: Hashable, Sendable, JSON.Coded {
        public var field: Datadog.RoutingRuleAppendTransformation.Field
        public var string: String
        public let type: Datadog.RoutingRuleAppendTransformation.TypeValue

        public init(field: Datadog.RoutingRuleAppendTransformation.Field, string: String) {
            self.field = field
            self.string = string
            self.type = .append
        }

        private init(field: Datadog.RoutingRuleAppendTransformation.Field, string: String, type: Datadog.RoutingRuleAppendTransformation.TypeValue) {
            self.field = field
            self.string = string
            self.type = type
        }
    }
}

extension Datadog.RoutingRuleAppendTransformation.Field {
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

extension Datadog.RoutingRuleAppendTransformation.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoutingRuleAppendTransformation {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case title
        case description
        case other(String)
    }
}

extension Datadog.RoutingRuleAppendTransformation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case append
    }
}
