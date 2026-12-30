public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSnapshotAdditionalConfig: Hashable, Sendable, JSON.Coded {
        public var templateVariables: [Datadog.CreateSnapshotTemplateVariable]?
        public var timeseriesLegendType: Datadog.CreateSnapshotAdditionalConfig.TimeseriesLegendType?
        public var timezoneOffsetMinutes: Int64?

        public init(
            templateVariables: [Datadog.CreateSnapshotTemplateVariable]? = nil,
            timeseriesLegendType: Datadog.CreateSnapshotAdditionalConfig.TimeseriesLegendType? = nil,
            timezoneOffsetMinutes: Int64? = nil
        ) {
            self.templateVariables = templateVariables
            self.timeseriesLegendType = timeseriesLegendType
            self.timezoneOffsetMinutes = timezoneOffsetMinutes
        }
    }
}

extension Datadog.CreateSnapshotAdditionalConfig.TimeseriesLegendType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "compact": .compact
            case "expanded": .expanded
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compact: "compact"
        case .expanded: "expanded"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateSnapshotAdditionalConfig {
    public enum TimeseriesLegendType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compact
        case expanded
        case none
        case other(String)
    }
}
