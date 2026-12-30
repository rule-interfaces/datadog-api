public import Datadog_Types_1
public import Datadog_Types_6
public import JSON

extension Datadog {
    public enum RoutingRuleTransformation: Hashable, Sendable, JSON.Coded {
        indirect case routingRuleAddTagsTransformation(Datadog.RoutingRuleAddTagsTransformation)
        indirect case routingRuleLowercaseTransformation(Datadog.RoutingRuleLowercaseTransformation)
        indirect case routingRuleUppercaseTransformation(Datadog.RoutingRuleUppercaseTransformation)
        indirect case routingRulePrependTransformation(Datadog.RoutingRulePrependTransformation)
        indirect case routingRuleReplaceTransformation(Datadog.RoutingRuleReplaceTransformation)
        indirect case routingRuleAppendTransformation(Datadog.RoutingRuleAppendTransformation)
        case other(JSON)
    }
}

extension Datadog.RoutingRuleTransformation {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("prepend") { return .routingRulePrependTransformation(try Datadog.RoutingRulePrependTransformation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("replace") { return .routingRuleReplaceTransformation(try Datadog.RoutingRuleReplaceTransformation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("append") { return .routingRuleAppendTransformation(try Datadog.RoutingRuleAppendTransformation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("add_tags") { return .routingRuleAddTagsTransformation(try Datadog.RoutingRuleAddTagsTransformation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("lowercase") { return .routingRuleLowercaseTransformation(try Datadog.RoutingRuleLowercaseTransformation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("uppercase") { return .routingRuleUppercaseTransformation(try Datadog.RoutingRuleUppercaseTransformation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .routingRuleAddTagsTransformation(let value): try Datadog.RoutingRuleAddTagsTransformation.coder.json(value)
                case .routingRuleLowercaseTransformation(let value): try Datadog.RoutingRuleLowercaseTransformation.coder.json(value)
                case .routingRuleUppercaseTransformation(let value): try Datadog.RoutingRuleUppercaseTransformation.coder.json(value)
                case .routingRulePrependTransformation(let value): try Datadog.RoutingRulePrependTransformation.coder.json(value)
                case .routingRuleReplaceTransformation(let value): try Datadog.RoutingRuleReplaceTransformation.coder.json(value)
                case .routingRuleAppendTransformation(let value): try Datadog.RoutingRuleAppendTransformation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
