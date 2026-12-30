public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxSessionDurationUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var maxSessionDuration: Int64

        public init(maxSessionDuration: Int64) {
            self.maxSessionDuration = maxSessionDuration
        }
    }
}
