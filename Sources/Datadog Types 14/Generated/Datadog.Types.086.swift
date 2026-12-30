public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionPolicyAttributes: Hashable, Sendable, JSON.Coded {
        public var bindings: [Datadog.RestrictionPolicyBinding]

        public init(bindings: [Datadog.RestrictionPolicyBinding]) {
            self.bindings = bindings
        }
    }
}
