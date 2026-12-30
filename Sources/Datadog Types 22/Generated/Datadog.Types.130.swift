public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SharedDashboardResponseAttributes
        public var id: String
        public var relationships: Datadog.SharedDashboardRelationships
        public let type: Datadog.SharedDashboardResponse.TypeValue

        public init(attributes: Datadog.SharedDashboardResponseAttributes, id: String, relationships: Datadog.SharedDashboardRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .sharedDashboard
        }

        private init(attributes: Datadog.SharedDashboardResponseAttributes, id: String, relationships: Datadog.SharedDashboardRelationships, type: Datadog.SharedDashboardResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.SharedDashboardResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SharedDashboardResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedDashboard = "shared_dashboard"
    }
}
