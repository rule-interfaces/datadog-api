public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyMapQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.JourneyMapQuery.DataSource
        public var search: Datadog.UserJourneySearch
        public var target: Datadog.JourneyMapTarget
        public var conversionType: Datadog.JourneyMapQuery.ConversionType?
        public var countingMethod: Datadog.JourneyMapQuery.CountingMethod?
        public var entriesPerStep: Int64?
        public var eventFilter: String?
        public var expandedPrefixes: [Datadog.JourneyMapExpandedPrefix]?
        public var groupBy: [Datadog.JourneyMapGroupBy]?

        public init(
            search: Datadog.UserJourneySearch,
            target: Datadog.JourneyMapTarget,
            conversionType: Datadog.JourneyMapQuery.ConversionType? = nil,
            countingMethod: Datadog.JourneyMapQuery.CountingMethod? = nil,
            entriesPerStep: Int64? = nil,
            eventFilter: String? = nil,
            expandedPrefixes: [Datadog.JourneyMapExpandedPrefix]? = nil,
            groupBy: [Datadog.JourneyMapGroupBy]? = nil
        ) {
            self.search = search
            self.target = target
            self.conversionType = conversionType
            self.countingMethod = countingMethod
            self.entriesPerStep = entriesPerStep
            self.eventFilter = eventFilter
            self.expandedPrefixes = expandedPrefixes
            self.groupBy = groupBy
            self.dataSource = .productAnalyticsJourney
        }

        private init(
            dataSource: Datadog.JourneyMapQuery.DataSource,
            search: Datadog.UserJourneySearch,
            target: Datadog.JourneyMapTarget,
            conversionType: Datadog.JourneyMapQuery.ConversionType?,
            countingMethod: Datadog.JourneyMapQuery.CountingMethod?,
            entriesPerStep: Int64?,
            eventFilter: String?,
            expandedPrefixes: [Datadog.JourneyMapExpandedPrefix]?,
            groupBy: [Datadog.JourneyMapGroupBy]?
        ) {
            self.dataSource = dataSource
            self.search = search
            self.target = target
            self.conversionType = conversionType
            self.countingMethod = countingMethod
            self.entriesPerStep = entriesPerStep
            self.eventFilter = eventFilter
            self.expandedPrefixes = expandedPrefixes
            self.groupBy = groupBy
        }
    }
}

extension Datadog.JourneyMapQuery.ConversionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversion": .conversion
            case "drop-off": .dropOff
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversion: "conversion"
        case .dropOff: "drop-off"
        case .other(let value): value
        }
    }
}

extension Datadog.JourneyMapQuery.CountingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uniques": .uniques
            case "totals": .totals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uniques: "uniques"
        case .totals: "totals"
        case .other(let value): value
        }
    }
}

extension Datadog.JourneyMapQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.JourneyMapQuery {
    public enum ConversionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversion
        case dropOff
        case other(String)
    }
}

extension Datadog.JourneyMapQuery {
    public enum CountingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uniques
        case totals
        case other(String)
    }
}

extension Datadog.JourneyMapQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAnalyticsJourney = "product_analytics_journey"
    }
}
