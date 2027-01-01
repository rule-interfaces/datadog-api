public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionGridCohortCell: Hashable, Sendable, JSON.Coded {
        public var cellCount: Int64?
        public var cellRate: Double?
        public var cellRelativeValueChange: Double?
        public var cellValue: Double?
        public var isPartialData: Bool?
        public var returnPeriodEndTime: Int64?
        public var returnPeriodIndex: Int64?
        public var returnPeriodStartTime: Int64?
        public var type: Datadog.ProductAnalyticsRetentionGridCohortCell.TypeValue?

        public init(
            cellCount: Int64? = nil,
            cellRate: Double? = nil,
            cellRelativeValueChange: Double? = nil,
            cellValue: Double? = nil,
            isPartialData: Bool? = nil,
            returnPeriodEndTime: Int64? = nil,
            returnPeriodIndex: Int64? = nil,
            returnPeriodStartTime: Int64? = nil,
            type: Datadog.ProductAnalyticsRetentionGridCohortCell.TypeValue? = nil
        ) {
            self.cellCount = cellCount
            self.cellRate = cellRate
            self.cellRelativeValueChange = cellRelativeValueChange
            self.cellValue = cellValue
            self.isPartialData = isPartialData
            self.returnPeriodEndTime = returnPeriodEndTime
            self.returnPeriodIndex = returnPeriodIndex
            self.returnPeriodStartTime = returnPeriodStartTime
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsRetentionGridCohortCell.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "raw": .raw
            case "aggregated": .aggregated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raw: "raw"
        case .aggregated: "aggregated"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsRetentionGridCohortCell {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raw
        case aggregated
        case other(String)
    }
}
