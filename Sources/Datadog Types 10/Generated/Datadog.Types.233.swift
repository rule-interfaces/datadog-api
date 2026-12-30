public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsListMeta: Hashable, Sendable, JSON.Coded {
        public var committedSpendUnit: Datadog.CommitmentsUnit?
        public var costUnit: Datadog.CommitmentsUnit?
        public var metadataExports: [Datadog.CommitmentsGcpMetadataExportStatus]?
        public var unusedCostUnavailable: Bool?

        public init(
            committedSpendUnit: Datadog.CommitmentsUnit? = nil,
            costUnit: Datadog.CommitmentsUnit? = nil,
            metadataExports: [Datadog.CommitmentsGcpMetadataExportStatus]? = nil,
            unusedCostUnavailable: Bool? = nil
        ) {
            self.committedSpendUnit = committedSpendUnit
            self.costUnit = costUnit
            self.metadataExports = metadataExports
            self.unusedCostUnavailable = unusedCostUnavailable
        }
    }
}
