public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationOnCallEscalationQueriesItemsTarget: Hashable, Sendable, JSON.Coded {
        public var dynamicTeamPaging: Bool?
        public var teamId: String?
        public var userId: String?

        public init(dynamicTeamPaging: Bool? = nil, teamId: String? = nil, userId: String? = nil) {
            self.dynamicTeamPaging = dynamicTeamPaging
            self.teamId = teamId
            self.userId = userId
        }
    }
}
