public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SankeyRumQuery: Hashable, Sendable, JSON.Coded {
        public var dataSource: Datadog.SankeyRumQuery.DataSource
        public var mode: Datadog.SankeyRumQuery.Mode
        public var queryString: String
        public var audienceFilters: Datadog.V1ProductAnalyticsAudienceFilters?
        public var entriesPerStep: Int64?
        public var joinKeys: Datadog.SankeyJoinKeys?
        public var numberOfSteps: Int64?
        public var occurrences: Datadog.ProductAnalyticsAudienceOccurrenceFilter?
        public var source: String?
        public var subqueryId: String?
        public var target: String?

        public init(
            dataSource: Datadog.SankeyRumQuery.DataSource,
            mode: Datadog.SankeyRumQuery.Mode,
            queryString: String,
            audienceFilters: Datadog.V1ProductAnalyticsAudienceFilters? = nil,
            entriesPerStep: Int64? = nil,
            joinKeys: Datadog.SankeyJoinKeys? = nil,
            numberOfSteps: Int64? = nil,
            occurrences: Datadog.ProductAnalyticsAudienceOccurrenceFilter? = nil,
            source: String? = nil,
            subqueryId: String? = nil,
            target: String? = nil
        ) {
            self.dataSource = dataSource
            self.mode = mode
            self.queryString = queryString
            self.audienceFilters = audienceFilters
            self.entriesPerStep = entriesPerStep
            self.joinKeys = joinKeys
            self.numberOfSteps = numberOfSteps
            self.occurrences = occurrences
            self.source = source
            self.subqueryId = subqueryId
            self.target = target
        }
    }
}

extension Datadog.SankeyRumQuery.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rum": .rum
            case "product_analytics": .productAnalytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rum: "rum"
        case .productAnalytics: "product_analytics"
        case .other(let value): value
        }
    }
}

extension Datadog.SankeyRumQuery.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "source": .source
            case "target": .target
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .source: "source"
        case .target: "target"
        case .other(let value): value
        }
    }
}

extension Datadog.SankeyRumQuery {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rum
        case productAnalytics
        case other(String)
    }
}

extension Datadog.SankeyRumQuery {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case source
        case target
        case other(String)
    }
}
