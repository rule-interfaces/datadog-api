public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableRowResourceDataAttributes: Hashable, Sendable, JSON.Coded {
        public var values: JSON?

        public init(values: JSON? = nil) {
            self.values = values
        }
    }
}
