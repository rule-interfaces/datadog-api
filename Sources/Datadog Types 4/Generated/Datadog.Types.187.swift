public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IFrameWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.IFrameWidgetDefinition.TypeValue
        public var url: String

        public init(url: String) {
            self.url = url
            self.type = .iframe
        }

        private init(type: Datadog.IFrameWidgetDefinition.TypeValue, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension Datadog.IFrameWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IFrameWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iframe
    }
}
