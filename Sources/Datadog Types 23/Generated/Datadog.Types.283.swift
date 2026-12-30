public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalarFormulaResponseAtrributes: Hashable, Sendable, JSON.Coded {
        public var columns: [Datadog.ScalarColumn]?

        public init(columns: [Datadog.ScalarColumn]? = nil) {
            self.columns = columns
        }
    }
}
