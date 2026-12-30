public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToplistWidgetFlat: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ToplistWidgetFlat.TypeValue

        public init() {
            self.type = .flat
        }

        private init(type: Datadog.ToplistWidgetFlat.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.ToplistWidgetFlat.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ToplistWidgetFlat {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flat
    }
}
