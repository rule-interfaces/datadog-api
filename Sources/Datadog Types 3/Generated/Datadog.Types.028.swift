public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCancelExperimentV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsConcludeExperimentV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var decisionVariantKey: String

        public init(decisionVariantKey: String) {
            self.decisionVariantKey = decisionVariantKey
        }
    }
}
