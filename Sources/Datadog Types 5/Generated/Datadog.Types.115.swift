public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoteWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var content: String
        public let type: Datadog.NoteWidgetDefinition.TypeValue
        public var backgroundColor: String?
        public var fontSize: String?
        public var hasPadding: Bool?
        public var showTick: Bool?
        public var textAlign: Datadog.NoteWidgetDefinition.TextAlign?
        public var tickEdge: Datadog.NoteWidgetDefinition.TickEdge?
        public var tickPos: String?
        public var verticalAlign: Datadog.NoteWidgetDefinition.VerticalAlign?

        public init(
            content: String,
            backgroundColor: String? = nil,
            fontSize: String? = nil,
            hasPadding: Bool? = nil,
            showTick: Bool? = nil,
            textAlign: Datadog.NoteWidgetDefinition.TextAlign? = nil,
            tickEdge: Datadog.NoteWidgetDefinition.TickEdge? = nil,
            tickPos: String? = nil,
            verticalAlign: Datadog.NoteWidgetDefinition.VerticalAlign? = nil
        ) {
            self.content = content
            self.backgroundColor = backgroundColor
            self.fontSize = fontSize
            self.hasPadding = hasPadding
            self.showTick = showTick
            self.textAlign = textAlign
            self.tickEdge = tickEdge
            self.tickPos = tickPos
            self.verticalAlign = verticalAlign
            self.type = .note
        }

        private init(
            content: String,
            type: Datadog.NoteWidgetDefinition.TypeValue,
            backgroundColor: String?,
            fontSize: String?,
            hasPadding: Bool?,
            showTick: Bool?,
            textAlign: Datadog.NoteWidgetDefinition.TextAlign?,
            tickEdge: Datadog.NoteWidgetDefinition.TickEdge?,
            tickPos: String?,
            verticalAlign: Datadog.NoteWidgetDefinition.VerticalAlign?
        ) {
            self.content = content
            self.type = type
            self.backgroundColor = backgroundColor
            self.fontSize = fontSize
            self.hasPadding = hasPadding
            self.showTick = showTick
            self.textAlign = textAlign
            self.tickEdge = tickEdge
            self.tickPos = tickPos
            self.verticalAlign = verticalAlign
        }
    }
}

extension Datadog.NoteWidgetDefinition.TextAlign {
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

extension Datadog.NoteWidgetDefinition.TickEdge {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bottom": .bottom
            case "left": .left
            case "right": .right
            case "top": .top
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bottom: "bottom"
        case .left: "left"
        case .right: "right"
        case .top: "top"
        case .other(let value): value
        }
    }
}

extension Datadog.NoteWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NoteWidgetDefinition.VerticalAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "center": .center
            case "top": .top
            case "bottom": .bottom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .center: "center"
        case .top: "top"
        case .bottom: "bottom"
        case .other(let value): value
        }
    }
}

extension Datadog.NoteWidgetDefinition {
    public enum TextAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.NoteWidgetDefinition {
    public enum TickEdge: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bottom
        case left
        case right
        case top
        case other(String)
    }
}

extension Datadog.NoteWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case note
    }
}

extension Datadog.NoteWidgetDefinition {
    public enum VerticalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case top
        case bottom
        case other(String)
    }
}
