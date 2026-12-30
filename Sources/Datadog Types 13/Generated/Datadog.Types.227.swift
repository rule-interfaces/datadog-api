public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemediationGroupOwners: Hashable, Sendable, JSON.Coded {
        public var codeowners: Datadog.RemediationGroupOwnerList
        public var teams: Datadog.RemediationGroupOwnerList

        public init(codeowners: Datadog.RemediationGroupOwnerList, teams: Datadog.RemediationGroupOwnerList) {
            self.codeowners = codeowners
            self.teams = teams
        }
    }
}
