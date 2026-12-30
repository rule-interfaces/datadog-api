public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCountSpec: Hashable, Sendable, JSON.Coded {
        public var count: Datadog.SLOCountDefinition

        public init(count: Datadog.SLOCountDefinition) {
            self.count = count
        }
    }
}
