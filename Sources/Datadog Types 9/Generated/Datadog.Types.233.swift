public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetMarker: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var displayType: String?
        public var label: String?
        public var time: String?

        public init(value: String, displayType: String? = nil, label: String? = nil, time: String? = nil) {
            self.value = value
            self.displayType = displayType
            self.label = label
            self.time = time
        }
    }
}
