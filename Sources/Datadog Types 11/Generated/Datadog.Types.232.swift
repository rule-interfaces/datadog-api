public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetInfoResponseDataAttributesResult: Hashable, Sendable, JSON.Coded {
        public var range: Datadog.FacetInfoResponseDataAttributesResultRange?
        public var values: [Datadog.FacetInfoResponseDataAttributesResultValuesItems]?

        public init(range: Datadog.FacetInfoResponseDataAttributesResultRange? = nil, values: [Datadog.FacetInfoResponseDataAttributesResultValuesItems]? = nil) {
            self.range = range
            self.values = values
        }
    }
}
