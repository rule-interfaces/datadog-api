public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretRuleDataAttributesMatchValidationInvalidHttpStatusCodeItems: Hashable, Sendable, JSON.Coded {
        public var end: Int64?
        public var start: Int64?

        public init(end: Int64? = nil, start: Int64? = nil) {
            self.end = end
            self.start = start
        }
    }
}
