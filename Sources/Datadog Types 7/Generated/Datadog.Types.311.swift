public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSLOResponseDataAttributesFacetsObjectInt: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var name: Double?

        public init(count: Int64? = nil, name: Double? = nil) {
            self.count = count
            self.name = name
        }
    }
}
