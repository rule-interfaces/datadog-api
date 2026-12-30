public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleActionSet: Hashable, Sendable, JSON.Coded {
        public var append: Bool?
        public var defaultValue: String?
        public var expression: String?
        public var field: String?
        public var inherited: Bool?
        public var name: String?
        public var `private`: Bool?
        public var scope: String?
        public var scopeField: String?
        public var size: Int64?
        public var ttl: Int64?
        public var value: Datadog.CloudWorkloadSecurityAgentRuleActionSetValue?

        public init(
            append: Bool? = nil,
            defaultValue: String? = nil,
            expression: String? = nil,
            field: String? = nil,
            inherited: Bool? = nil,
            name: String? = nil,
            private: Bool? = nil,
            scope: String? = nil,
            scopeField: String? = nil,
            size: Int64? = nil,
            ttl: Int64? = nil,
            value: Datadog.CloudWorkloadSecurityAgentRuleActionSetValue? = nil
        ) {
            self.append = append
            self.defaultValue = defaultValue
            self.expression = expression
            self.field = field
            self.inherited = inherited
            self.name = name
            self.`private` = `private`
            self.scope = scope
            self.scopeField = scopeField
            self.size = size
            self.ttl = ttl
            self.value = value
        }
    }
}
