public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentCreateOnCallPageDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var role: Datadog.IncidentPageRoleReference?
        public var services: [String]?
        public var tags: [String]?
        public var target: Datadog.IncidentPageTarget?
        public var title: String?

        public init(
            description: String? = nil,
            role: Datadog.IncidentPageRoleReference? = nil,
            services: [String]? = nil,
            tags: [String]? = nil,
            target: Datadog.IncidentPageTarget? = nil,
            title: String? = nil
        ) {
            self.description = description
            self.role = role
            self.services = services
            self.tags = tags
            self.target = target
            self.title = title
        }
    }
}
