public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitGraphWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var size: Datadog.SplitGraphWidgetDefinition.Size
        public var sourceWidgetDefinition: Datadog.SplitGraphSourceWidgetDefinition
        public var splitConfig: Datadog.SplitConfig
        public let type: Datadog.SplitGraphWidgetDefinition.TypeValue
        public var hasUniformYAxes: Bool?
        public var time: Datadog.WidgetTime?
        public var title: String?

        public init(
            size: Datadog.SplitGraphWidgetDefinition.Size,
            sourceWidgetDefinition: Datadog.SplitGraphSourceWidgetDefinition,
            splitConfig: Datadog.SplitConfig,
            hasUniformYAxes: Bool? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil
        ) {
            self.size = size
            self.sourceWidgetDefinition = sourceWidgetDefinition
            self.splitConfig = splitConfig
            self.hasUniformYAxes = hasUniformYAxes
            self.time = time
            self.title = title
            self.type = .splitGroup
        }

        private init(
            size: Datadog.SplitGraphWidgetDefinition.Size,
            sourceWidgetDefinition: Datadog.SplitGraphSourceWidgetDefinition,
            splitConfig: Datadog.SplitConfig,
            type: Datadog.SplitGraphWidgetDefinition.TypeValue,
            hasUniformYAxes: Bool?,
            time: Datadog.WidgetTime?,
            title: String?
        ) {
            self.size = size
            self.sourceWidgetDefinition = sourceWidgetDefinition
            self.splitConfig = splitConfig
            self.type = type
            self.hasUniformYAxes = hasUniformYAxes
            self.time = time
            self.title = title
        }
    }
}

extension Datadog.SplitGraphWidgetDefinition.Size {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "xs": .xs
            case "sm": .sm
            case "md": .md
            case "lg": .lg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .xs: "xs"
        case .sm: "sm"
        case .md: "md"
        case .lg: "lg"
        case .other(let value): value
        }
    }
}

extension Datadog.SplitGraphWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SplitGraphWidgetDefinition {
    public enum Size: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case xs
        case sm
        case md
        case lg
        case other(String)
    }
}

extension Datadog.SplitGraphWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splitGroup = "split_group"
    }
}
