public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentOnCallPageDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var pageTarget: Datadog.IncidentOnCallPageTarget?
        public var teamId: String?

        public init(key: String? = nil, pageTarget: Datadog.IncidentOnCallPageTarget? = nil, teamId: String? = nil) {
            self.key = key
            self.pageTarget = pageTarget
            self.teamId = teamId
        }
    }
}
