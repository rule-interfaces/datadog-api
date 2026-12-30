public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLinkCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamLinkAttributes
        public let type: Datadog.TeamLinkCreate.TypeValue

        public init(attributes: Datadog.TeamLinkAttributes) {
            self.attributes = attributes
            self.type = .teamLinks
        }

        private init(attributes: Datadog.TeamLinkAttributes, type: Datadog.TeamLinkCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TeamLinkCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamLinkCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamLinks = "team_links"
    }
}
