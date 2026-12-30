public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertValueWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var alertId: String
        public let type: Datadog.AlertValueWidgetDefinition.TypeValue
        public var description: String?
        public var precision: Int64?
        public var textAlign: Datadog.AlertValueWidgetDefinition.TextAlign?
        public var title: String?
        public var titleAlign: Datadog.AlertValueWidgetDefinition.TitleAlign?
        public var titleSize: String?
        public var unit: String?

        public init(
            alertId: String,
            description: String? = nil,
            precision: Int64? = nil,
            textAlign: Datadog.AlertValueWidgetDefinition.TextAlign? = nil,
            title: String? = nil,
            titleAlign: Datadog.AlertValueWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil,
            unit: String? = nil
        ) {
            self.alertId = alertId
            self.description = description
            self.precision = precision
            self.textAlign = textAlign
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.unit = unit
            self.type = .alertValue
        }

        private init(
            alertId: String,
            type: Datadog.AlertValueWidgetDefinition.TypeValue,
            description: String?,
            precision: Int64?,
            textAlign: Datadog.AlertValueWidgetDefinition.TextAlign?,
            title: String?,
            titleAlign: Datadog.AlertValueWidgetDefinition.TitleAlign?,
            titleSize: String?,
            unit: String?
        ) {
            self.alertId = alertId
            self.type = type
            self.description = description
            self.precision = precision
            self.textAlign = textAlign
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.unit = unit
        }
    }
}

extension Datadog.AlertValueWidgetDefinition.TextAlign {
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

extension Datadog.AlertValueWidgetDefinition.TitleAlign {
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

extension Datadog.AlertValueWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AlertValueWidgetDefinition {
    public enum TextAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.AlertValueWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.AlertValueWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alertValue = "alert_value"
    }
}
