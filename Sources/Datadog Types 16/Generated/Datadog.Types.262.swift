public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_2
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbeddedAppWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.EmbeddedAppWidgetDefinition.TypeValue
        public var appId: String?
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var inputs: [Datadog.EmbeddedAppWidgetInput]?
        public var templateId: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.EmbeddedAppWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            appId: String? = nil,
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            inputs: [Datadog.EmbeddedAppWidgetInput]? = nil,
            templateId: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.EmbeddedAppWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.appId = appId
            self.customLinks = customLinks
            self.description = description
            self.inputs = inputs
            self.templateId = templateId
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .embeddedApp
        }

        private init(
            type: Datadog.EmbeddedAppWidgetDefinition.TypeValue,
            appId: String?,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            inputs: [Datadog.EmbeddedAppWidgetInput]?,
            templateId: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.EmbeddedAppWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.type = type
            self.appId = appId
            self.customLinks = customLinks
            self.description = description
            self.inputs = inputs
            self.templateId = templateId
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.EmbeddedAppWidgetDefinition.TitleAlign {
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

extension Datadog.EmbeddedAppWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EmbeddedAppWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.EmbeddedAppWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case embeddedApp = "embedded_app"
    }
}
