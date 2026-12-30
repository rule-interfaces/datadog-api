public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetRespData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.RulesetRespData.TypeValue
        public var attributes: Datadog.RulesetRespDataAttributes?
        public var id: String?

        public init(attributes: Datadog.RulesetRespDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .ruleset
        }

        private init(type: Datadog.RulesetRespData.TypeValue, attributes: Datadog.RulesetRespDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.RulesetRespData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RulesetRespData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ruleset
    }
}
