public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionReferenceTableColumn: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var alias: String?

        public init(name: String, alias: String? = nil) {
            self.name = name
            self.alias = alias
        }
    }
}
