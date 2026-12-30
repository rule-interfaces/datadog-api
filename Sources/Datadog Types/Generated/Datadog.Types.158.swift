public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.TableWidgetRequest]
        public let type: Datadog.TableWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var hasSearchBar: Datadog.TableWidgetDefinition.HasSearchBar?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.TableWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.TableWidgetRequest],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            hasSearchBar: Datadog.TableWidgetDefinition.HasSearchBar? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.TableWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.hasSearchBar = hasSearchBar
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .queryTable
        }

        private init(
            requests: [Datadog.TableWidgetRequest],
            type: Datadog.TableWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            hasSearchBar: Datadog.TableWidgetDefinition.HasSearchBar?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.TableWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.hasSearchBar = hasSearchBar
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.TableWidgetDefinition.HasSearchBar {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension Datadog.TableWidgetDefinition.TitleAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "center": .center
            case "left": .left
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .center: "center"
        case .left: "left"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension Datadog.TableWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TableWidgetDefinition {
    public enum HasSearchBar: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case auto
        case other(String)
    }
}

extension Datadog.TableWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.TableWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queryTable = "query_table"
    }
}
