public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKeyMetadataAttributes: Hashable, Sendable, JSON.Coded {
        public var cardinalityByAccount: [String: Int64]
        public var costCovered: Double
        public var metric: String
        public var rowCount: Int64
        public var tagSources: [String]
        public var topValuesByAccount: [String: [String]]
        public var date: String?

        public init(cardinalityByAccount: [String: Int64], costCovered: Double, metric: String, rowCount: Int64, tagSources: [String], topValuesByAccount: [String: [String]], date: String? = nil) {
            self.cardinalityByAccount = cardinalityByAccount
            self.costCovered = costCovered
            self.metric = metric
            self.rowCount = rowCount
            self.tagSources = tagSources
            self.topValuesByAccount = topValuesByAccount
            self.date = date
        }
    }
}
