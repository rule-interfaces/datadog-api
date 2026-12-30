public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardIncludedDashboard: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SharedDashboardIncludedDashboardAttributes
        public var id: String
        public let type: Datadog.SharedDashboardIncludedDashboard.TypeValue

        public init(attributes: Datadog.SharedDashboardIncludedDashboardAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .dashboard
        }

        private init(attributes: Datadog.SharedDashboardIncludedDashboardAttributes, id: String, type: Datadog.SharedDashboardIncludedDashboard.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SharedDashboardIncludedDashboard.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SharedDashboardIncludedDashboard {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashboard
    }
}
