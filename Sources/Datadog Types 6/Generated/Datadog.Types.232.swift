public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMPermanentRetentionFilterEditability: Hashable, Sendable, JSON.Coded {
        public var traceEditable: Bool?

        public init(traceEditable: Bool? = nil) {
            self.traceEditable = traceEditable
        }
    }
}
