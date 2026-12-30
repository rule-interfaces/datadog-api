import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_19
public import Datadog_Types_3
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobDefinition: Hashable, Sendable, JSON.Coded {
        public var cases: [Datadog.SecurityMonitoringRuleCaseCreate]
        public var from: Int64
        public var index: String
        public var message: String
        public var name: String
        public var queries: [Datadog.HistoricalJobQuery]
        public var to: Int64
        @Named("calculatedFields")
        public var calculatedFields: [Datadog.CalculatedField]?
        @Named("groupSignalsBy")
        public var groupSignalsBy: [String]?
        @Named("isBackfillJob")
        public var isBackfillJob: Bool?
        @Named("isShadowDeployed")
        public var isShadowDeployed: Bool?
        public var options: Datadog.HistoricalJobOptions?
        @Named("projectedPerQuery")
        public var projectedPerQuery: [String]?
        @Named("referenceTables")
        public var referenceTables: [Datadog.SecurityMonitoringReferenceTable]?
        public var tags: [String]?
        @Named("thirdPartyCases")
        public var thirdPartyCases: [Datadog.SecurityMonitoringThirdPartyRuleCaseCreate]?
        public var type: String?

        public init(
            cases: [Datadog.SecurityMonitoringRuleCaseCreate],
            from: Int64,
            index: String,
            message: String,
            name: String,
            queries: [Datadog.HistoricalJobQuery],
            to: Int64,
            calculatedFields: [Datadog.CalculatedField]? = nil,
            groupSignalsBy: [String]? = nil,
            isBackfillJob: Bool? = nil,
            isShadowDeployed: Bool? = nil,
            options: Datadog.HistoricalJobOptions? = nil,
            projectedPerQuery: [String]? = nil,
            referenceTables: [Datadog.SecurityMonitoringReferenceTable]? = nil,
            tags: [String]? = nil,
            thirdPartyCases: [Datadog.SecurityMonitoringThirdPartyRuleCaseCreate]? = nil,
            type: String? = nil
        ) {
            self.cases = cases
            self.from = from
            self.index = index
            self.message = message
            self.name = name
            self.queries = queries
            self.to = to
            self.calculatedFields = calculatedFields
            self.groupSignalsBy = groupSignalsBy
            self.isBackfillJob = isBackfillJob
            self.isShadowDeployed = isShadowDeployed
            self.options = options
            self.projectedPerQuery = projectedPerQuery
            self.referenceTables = referenceTables
            self.tags = tags
            self.thirdPartyCases = thirdPartyCases
            self.type = type
        }
    }
}
