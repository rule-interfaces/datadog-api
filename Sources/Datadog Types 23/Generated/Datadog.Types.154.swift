public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SastRulesetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SastRulesetData

        public init(data: Datadog.SastRulesetData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretRuleArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecretRuleData]

        public init(data: [Datadog.SecretRuleData]) {
            self.data = data
        }
    }
}
