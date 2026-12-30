public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var allowedValues: [String]
        public var defaultValue: JSON
        public var description: String
        public var name: String
        public var valueType: String

        public init(allowedValues: [String], defaultValue: JSON, description: String, name: String, valueType: String) {
            self.allowedValues = allowedValues
            self.defaultValue = defaultValue
            self.description = description
            self.name = name
            self.valueType = valueType
        }
    }
}
