public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionUserJourneyQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.UserJourneyFormulaCompute
        public let dataSource: Datadog.FormulaAndFunctionUserJourneyQueryDefinition.DataSource
        public var name: String
        public var search: Datadog.UserJourneySearch
        public var groupBy: [Datadog.UserJourneyFormulaGroupBy]?

        public init(compute: Datadog.UserJourneyFormulaCompute, name: String, search: Datadog.UserJourneySearch, groupBy: [Datadog.UserJourneyFormulaGroupBy]? = nil) {
            self.compute = compute
            self.name = name
            self.search = search
            self.groupBy = groupBy
            self.dataSource = .productAnalyticsJourney
        }

        private init(
            compute: Datadog.UserJourneyFormulaCompute,
            dataSource: Datadog.FormulaAndFunctionUserJourneyQueryDefinition.DataSource,
            name: String,
            search: Datadog.UserJourneySearch,
            groupBy: [Datadog.UserJourneyFormulaGroupBy]?
        ) {
            self.compute = compute
            self.dataSource = dataSource
            self.name = name
            self.search = search
            self.groupBy = groupBy
        }
    }
}

extension Datadog.FormulaAndFunctionUserJourneyQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.FormulaAndFunctionUserJourneyQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAnalyticsJourney = "product_analytics_journey"
    }
}
