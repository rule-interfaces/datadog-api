public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetInfoResponseDataAttributesResultValuesItems: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var value: String?

        public init(count: Int64? = nil, value: String? = nil) {
            self.count = count
            self.value = value
        }
    }
}
