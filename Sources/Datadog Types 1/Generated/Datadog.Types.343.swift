public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BarChartWidgetFlat: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.BarChartWidgetFlat.TypeValue

        public init() {
            self.type = .flat
        }

        private init(type: Datadog.BarChartWidgetFlat.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.BarChartWidgetFlat.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BarChartWidgetFlat {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flat
    }
}
