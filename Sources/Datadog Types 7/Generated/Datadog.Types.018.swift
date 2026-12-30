public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardUpdateRequestGlobalTime: Hashable, Sendable, JSON.Coded {
        public var liveSpan: Datadog.SharedDashboardUpdateRequestGlobalTime.LiveSpan?

        public init(liveSpan: Datadog.SharedDashboardUpdateRequestGlobalTime.LiveSpan? = nil) {
            self.liveSpan = liveSpan
        }
    }
}

extension Datadog.SharedDashboardUpdateRequestGlobalTime.LiveSpan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "15m": ._15M
            case "1h": ._1H
            case "4h": ._4H
            case "1d": ._1D
            case "2d": ._2D
            case "1w": ._1W
            case "1mo": ._1Mo
            case "3mo": ._3Mo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._15M: "15m"
        case ._1H: "1h"
        case ._4H: "4h"
        case ._1D: "1d"
        case ._2D: "2d"
        case ._1W: "1w"
        case ._1Mo: "1mo"
        case ._3Mo: "3mo"
        case .other(let value): value
        }
    }
}

extension Datadog.SharedDashboardUpdateRequestGlobalTime {
    public enum LiveSpan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _15M
        case _1H
        case _4H
        case _1D
        case _2D
        case _1W
        case _1Mo
        case _3Mo
        case other(String)
    }
}
