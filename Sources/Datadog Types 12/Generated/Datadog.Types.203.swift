public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabFacetValuesAttributes: Hashable, Sendable, JSON.Coded {
        public var facetName: String
        public var facetType: String
        public var values: [String]
        public var metricStatRanges: [Datadog.ModelLabMetricStatRange]?
        public var numericRange: Datadog.ModelLabNumericRange?

        public init(facetName: String, facetType: String, values: [String], metricStatRanges: [Datadog.ModelLabMetricStatRange]? = nil, numericRange: Datadog.ModelLabNumericRange? = nil) {
            self.facetName = facetName
            self.facetType = facetType
            self.values = values
            self.metricStatRanges = metricStatRanges
            self.numericRange = numericRange
        }
    }
}
