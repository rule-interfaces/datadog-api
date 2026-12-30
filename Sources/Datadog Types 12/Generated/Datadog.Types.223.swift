public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionDataJobsQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var jobType: String
        public var jobsQuery: String
        public var name: String
        public var queryDialect: String
        public var monitorOptions: Datadog.MonitorFormulaAndFunctionDataJobsMonitorOptions?
        public var runFilter: String?

        public init(jobType: String, jobsQuery: String, name: String, queryDialect: String, monitorOptions: Datadog.MonitorFormulaAndFunctionDataJobsMonitorOptions? = nil, runFilter: String? = nil) {
            self.jobType = jobType
            self.jobsQuery = jobsQuery
            self.name = name
            self.queryDialect = queryDialect
            self.monitorOptions = monitorOptions
            self.runFilter = runFilter
        }
    }
}
