public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapInlineNodeValueColumnMeta: Hashable, Sendable, JSON.Coded {
        public var unit: Datadog.NumberFormatUnit?

        public init(unit: Datadog.NumberFormatUnit? = nil) {
            self.unit = unit
        }
    }
}
