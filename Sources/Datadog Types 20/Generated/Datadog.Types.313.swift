public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetNumberFormat: Hashable, Sendable, JSON.Coded {
        public var unit: Datadog.NumberFormatUnit?
        public var unitScale: Datadog.NumberFormatUnitScale?

        public init(unit: Datadog.NumberFormatUnit? = nil, unitScale: Datadog.NumberFormatUnitScale? = nil) {
            self.unit = unit
            self.unitScale = unitScale
        }
    }
}
