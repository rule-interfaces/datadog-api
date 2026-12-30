public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetCustomLink: Hashable, Sendable, JSON.Coded {
        public var isHidden: Bool?
        public var label: String?
        public var link: String?
        public var overrideLabel: String?

        public init(isHidden: Bool? = nil, label: String? = nil, link: String? = nil, overrideLabel: String? = nil) {
            self.isHidden = isHidden
            self.label = label
            self.link = link
            self.overrideLabel = overrideLabel
        }
    }
}
