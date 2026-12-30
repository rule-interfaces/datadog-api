public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateSubjectTypeV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var migrationMetadata: JSON?
        public var productAnalyticsAttribute: String?
        public var warehouseColumnNames: [String]?

        public init(name: String, migrationMetadata: JSON? = nil, productAnalyticsAttribute: String? = nil, warehouseColumnNames: [String]? = nil) {
            self.name = name
            self.migrationMetadata = migrationMetadata
            self.productAnalyticsAttribute = productAnalyticsAttribute
            self.warehouseColumnNames = warehouseColumnNames
        }
    }
}
