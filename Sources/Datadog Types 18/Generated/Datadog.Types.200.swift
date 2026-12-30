public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerpackGroupWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var layoutType: String
        public var type: String
        public var widgets: [Datadog.PowerpackInnerWidgets]
        public var showTitle: Bool?
        public var title: String?

        public init(layoutType: String, type: String, widgets: [Datadog.PowerpackInnerWidgets], showTitle: Bool? = nil, title: String? = nil) {
            self.layoutType = layoutType
            self.type = type
            self.widgets = widgets
            self.showTitle = showTitle
            self.title = title
        }
    }
}
