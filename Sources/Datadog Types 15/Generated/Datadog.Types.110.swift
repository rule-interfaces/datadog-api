public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StegadographyWidget: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.StegadographyWidgetAttributes
        public var id: String
        public let type: Datadog.StegadographyWidget.TypeValue

        public init(attributes: Datadog.StegadographyWidgetAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .widget
        }

        private init(attributes: Datadog.StegadographyWidgetAttributes, id: String, type: Datadog.StegadographyWidget.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.StegadographyWidget.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StegadographyWidget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case widget
    }
}
