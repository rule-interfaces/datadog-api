public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetNewFixedSpan: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var to: Int64
        public let type: Datadog.WidgetNewFixedSpan.TypeValue
        public var hideIncompleteCostData: Bool?

        public init(from: Int64, to: Int64, hideIncompleteCostData: Bool? = nil) {
            self.from = from
            self.to = to
            self.hideIncompleteCostData = hideIncompleteCostData
            self.type = .fixed
        }

        private init(from: Int64, to: Int64, type: Datadog.WidgetNewFixedSpan.TypeValue, hideIncompleteCostData: Bool?) {
            self.from = from
            self.to = to
            self.type = type
            self.hideIncompleteCostData = hideIncompleteCostData
        }
    }
}

extension Datadog.WidgetNewFixedSpan.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WidgetNewFixedSpan {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fixed
    }
}
