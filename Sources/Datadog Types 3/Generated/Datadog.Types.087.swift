public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsSubjectTypeV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var experimentCount: Int64?
        public var exposureSourceCount: Int64?
        public var isDefault: Bool?
        public var metricSqlModelCount: Int64?
        public var migrationMetadata: JSON?
        public var name: String?
        public var productAnalyticsAttribute: String?
        public var protocolCount: Int64?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var warehouseColumnNames: [String]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            experimentCount: Int64? = nil,
            exposureSourceCount: Int64? = nil,
            isDefault: Bool? = nil,
            metricSqlModelCount: Int64? = nil,
            migrationMetadata: JSON? = nil,
            name: String? = nil,
            productAnalyticsAttribute: String? = nil,
            protocolCount: Int64? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            warehouseColumnNames: [String]? = nil
        ) {
            self.createdAt = createdAt
            self.experimentCount = experimentCount
            self.exposureSourceCount = exposureSourceCount
            self.isDefault = isDefault
            self.metricSqlModelCount = metricSqlModelCount
            self.migrationMetadata = migrationMetadata
            self.name = name
            self.productAnalyticsAttribute = productAnalyticsAttribute
            self.protocolCount = protocolCount
            self.updatedAt = updatedAt
            self.warehouseColumnNames = warehouseColumnNames
        }
    }
}
