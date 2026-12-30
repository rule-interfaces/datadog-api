public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultTab: Hashable, Sendable, JSON.Coded {
        public var focused: Bool?
        public var title: String?
        public var url: String?

        public init(focused: Bool? = nil, title: String? = nil, url: String? = nil) {
            self.focused = focused
            self.title = title
            self.url = url
        }
    }
}
