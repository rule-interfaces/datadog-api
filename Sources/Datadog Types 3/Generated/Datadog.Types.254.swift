public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsVariantResultsV2DTODataAttributesMetricsItemsCoverageSummary: Hashable, Sendable, JSON.Coded {
        public var controlTotal: Double?
        public var coverage: Double?
        public var coverageUnavailableReason: String?
        public var eligiblePopulationTotal: Double?
        public var experimentTotal: Double?
        public var globalMetricTotal: Double?
        public var trafficAllocation: Double?

        public init(
            controlTotal: Double? = nil,
            coverage: Double? = nil,
            coverageUnavailableReason: String? = nil,
            eligiblePopulationTotal: Double? = nil,
            experimentTotal: Double? = nil,
            globalMetricTotal: Double? = nil,
            trafficAllocation: Double? = nil
        ) {
            self.controlTotal = controlTotal
            self.coverage = coverage
            self.coverageUnavailableReason = coverageUnavailableReason
            self.eligiblePopulationTotal = eligiblePopulationTotal
            self.experimentTotal = experimentTotal
            self.globalMetricTotal = globalMetricTotal
            self.trafficAllocation = trafficAllocation
        }
    }
}
