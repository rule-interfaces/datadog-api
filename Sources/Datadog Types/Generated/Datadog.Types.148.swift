public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public let layoutType: Datadog.GroupWidgetDefinition.LayoutType
        public let type: Datadog.GroupWidgetDefinition.TypeValue
        public var widgets: [Datadog.Widget]
        public var backgroundColor: String?
        public var bannerImg: String?
        public var showTitle: Bool?
        public var title: String?
        public var titleAlign: Datadog.GroupWidgetDefinition.TitleAlign?

        public init(
            widgets: [Datadog.Widget],
            backgroundColor: String? = nil,
            bannerImg: String? = nil,
            showTitle: Bool? = nil,
            title: String? = nil,
            titleAlign: Datadog.GroupWidgetDefinition.TitleAlign? = nil
        ) {
            self.widgets = widgets
            self.backgroundColor = backgroundColor
            self.bannerImg = bannerImg
            self.showTitle = showTitle
            self.title = title
            self.titleAlign = titleAlign
            self.layoutType = .ordered
            self.type = .group
        }

        private init(
            layoutType: Datadog.GroupWidgetDefinition.LayoutType,
            type: Datadog.GroupWidgetDefinition.TypeValue,
            widgets: [Datadog.Widget],
            backgroundColor: String?,
            bannerImg: String?,
            showTitle: Bool?,
            title: String?,
            titleAlign: Datadog.GroupWidgetDefinition.TitleAlign?
        ) {
            self.layoutType = layoutType
            self.type = type
            self.widgets = widgets
            self.backgroundColor = backgroundColor
            self.bannerImg = bannerImg
            self.showTitle = showTitle
            self.title = title
            self.titleAlign = titleAlign
        }
    }
}

extension Datadog.GroupWidgetDefinition.LayoutType {
    public var description: String { rawValue }
}

extension Datadog.GroupWidgetDefinition.TitleAlign {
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

extension Datadog.GroupWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GroupWidgetDefinition {
    public enum LayoutType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ordered
    }
}

extension Datadog.GroupWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.GroupWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}
