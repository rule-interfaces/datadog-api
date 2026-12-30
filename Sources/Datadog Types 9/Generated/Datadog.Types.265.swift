public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetLegacyLiveSpan: Hashable, Sendable, JSON.Coded {
        public var hideIncompleteCostData: Bool?
        public var liveSpan: Datadog.WidgetLegacyLiveSpan.LiveSpan?

        public init(hideIncompleteCostData: Bool? = nil, liveSpan: Datadog.WidgetLegacyLiveSpan.LiveSpan? = nil) {
            self.hideIncompleteCostData = hideIncompleteCostData
            self.liveSpan = liveSpan
        }
    }
}

extension Datadog.WidgetLegacyLiveSpan.LiveSpan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1m": ._1M
            case "5m": ._5M
            case "10m": ._10M
            case "15m": ._15M
            case "30m": ._30M
            case "1h": ._1H
            case "4h": ._4H
            case "1d": ._1D
            case "2d": ._2D
            case "1w": ._1W
            case "1mo": ._1Mo
            case "3mo": ._3Mo
            case "6mo": ._6Mo
            case "week_to_date": .weekToDate
            case "month_to_date": .monthToDate
            case "1y": ._1Y
            case "alert": .alert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1M: "1m"
        case ._5M: "5m"
        case ._10M: "10m"
        case ._15M: "15m"
        case ._30M: "30m"
        case ._1H: "1h"
        case ._4H: "4h"
        case ._1D: "1d"
        case ._2D: "2d"
        case ._1W: "1w"
        case ._1Mo: "1mo"
        case ._3Mo: "3mo"
        case ._6Mo: "6mo"
        case .weekToDate: "week_to_date"
        case .monthToDate: "month_to_date"
        case ._1Y: "1y"
        case .alert: "alert"
        case .other(let value): value
        }
    }
}

extension Datadog.WidgetLegacyLiveSpan {
    public enum LiveSpan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1M
        case _5M
        case _10M
        case _15M
        case _30M
        case _1H
        case _4H
        case _1D
        case _2D
        case _1W
        case _1Mo
        case _3Mo
        case _6Mo
        case weekToDate
        case monthToDate
        case _1Y
        case alert
        case other(String)
    }
}
