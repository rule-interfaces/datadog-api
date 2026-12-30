public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardFixedTimeframe: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var to: Int64
        public let type: Datadog.DashboardFixedTimeframe.TypeValue

        public init(from: Int64, to: Int64) {
            self.from = from
            self.to = to
            self.type = .fixed
        }

        private init(from: Int64, to: Int64, type: Datadog.DashboardFixedTimeframe.TypeValue) {
            self.from = from
            self.to = to
            self.type = type
        }
    }
}

extension Datadog.DashboardFixedTimeframe.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DashboardFixedTimeframe {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fixed
    }
}
