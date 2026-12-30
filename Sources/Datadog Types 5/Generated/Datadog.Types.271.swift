public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionDataQualitySnowflakeSettings: Hashable, Sendable, JSON.Coded {
        public var warehouse: String?

        public init(warehouse: String? = nil) {
            self.warehouse = warehouse
        }
    }
}
