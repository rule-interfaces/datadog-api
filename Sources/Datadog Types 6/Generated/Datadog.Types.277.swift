public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleRerouteToTeamAction: Hashable, Sendable, JSON.Coded {
        public var destinationTeamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.RoutingRuleRerouteToTeamAction.TypeValue

        public init(destinationTeamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.destinationTeamId = destinationTeamId
            self.type = .rerouteToTeam
        }

        private init(destinationTeamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.RoutingRuleRerouteToTeamAction.TypeValue) {
            self.destinationTeamId = destinationTeamId
            self.type = type
        }
    }
}

extension Datadog.RoutingRuleRerouteToTeamAction.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoutingRuleRerouteToTeamAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rerouteToTeam = "reroute_to_team"
    }
}
