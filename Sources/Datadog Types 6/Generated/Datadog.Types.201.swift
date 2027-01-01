public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleLowercaseTransformation: Hashable, Sendable, JSON.Coded {
        public var field: Datadog.RoutingRuleLowercaseTransformation.Field
        public let type: Datadog.RoutingRuleLowercaseTransformation.TypeValue

        public init(field: Datadog.RoutingRuleLowercaseTransformation.Field) {
            self.field = field
            self.type = .lowercase
        }

        private init(field: Datadog.RoutingRuleLowercaseTransformation.Field, type: Datadog.RoutingRuleLowercaseTransformation.TypeValue) {
            self.field = field
            self.type = type
        }
    }
}

extension Datadog.RoutingRuleLowercaseTransformation.Field {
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

extension Datadog.RoutingRuleLowercaseTransformation.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoutingRuleLowercaseTransformation {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case title
        case description
        case other(String)
    }
}

extension Datadog.RoutingRuleLowercaseTransformation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lowercase
    }
}
