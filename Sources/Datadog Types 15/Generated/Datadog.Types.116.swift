public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLink: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamLinkAttributes
        public var id: String
        public let type: Datadog.TeamLink.TypeValue

        public init(attributes: Datadog.TeamLinkAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .teamLinks
        }

        private init(attributes: Datadog.TeamLinkAttributes, id: String, type: Datadog.TeamLink.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TeamLink.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamLinks = "team_links"
    }
}
