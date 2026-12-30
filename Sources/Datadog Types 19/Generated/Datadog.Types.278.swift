public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToplistWidgetStyle: Hashable, Sendable, JSON.Coded {
        public var display: Datadog.ToplistWidgetDisplay?
        public var palette: String?
        public var scaling: Datadog.ToplistWidgetStyle.Scaling?

        public init(display: Datadog.ToplistWidgetDisplay? = nil, palette: String? = nil, scaling: Datadog.ToplistWidgetStyle.Scaling? = nil) {
            self.display = display
            self.palette = palette
            self.scaling = scaling
        }
    }
}

extension Datadog.ToplistWidgetStyle.Scaling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "absolute": .absolute
            case "relative": .relative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .absolute: "absolute"
        case .relative: "relative"
        case .other(let value): value
        }
    }
}

extension Datadog.ToplistWidgetStyle {
    public enum Scaling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case absolute
        case relative
        case other(String)
    }
}
