public import Coder
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipRuleResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var matchType: Datadog.TeamsOwnershipRuleResponseAttributes.MatchType
        public var service: String
        public var teams: [Datadog.TeamsOwnershipRuleTeamMapping]
        public var viewName: String

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            matchType: Datadog.TeamsOwnershipRuleResponseAttributes.MatchType,
            service: String,
            teams: [Datadog.TeamsOwnershipRuleTeamMapping],
            viewName: String
        ) {
            self.applicationId = applicationId
            self.matchType = matchType
            self.service = service
            self.teams = teams
            self.viewName = viewName
        }
    }
}

extension Datadog.TeamsOwnershipRuleResponseAttributes.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "prefix": .prefix
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .prefix: "prefix"
        case .other(let value): value
        }
    }
}

extension Datadog.TeamsOwnershipRuleResponseAttributes {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case prefix
        case other(String)
    }
}
