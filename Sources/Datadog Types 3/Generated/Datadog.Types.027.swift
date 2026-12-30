public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchSubjectTypeV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var migrationMetadata: JSON?
        public var name: String?
        public var productAnalyticsAttribute: String?
        public var warehouseColumnNames: [String]?

        public init(migrationMetadata: JSON? = nil, name: String? = nil, productAnalyticsAttribute: String? = nil, warehouseColumnNames: [String]? = nil) {
            self.migrationMetadata = migrationMetadata
            self.name = name
            self.productAnalyticsAttribute = productAnalyticsAttribute
            self.warehouseColumnNames = warehouseColumnNames
        }
    }
}
