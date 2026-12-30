public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLinkAttributes: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var url: String
        public var position: Int32?
        public var teamId: String?

        public init(label: String, url: String, position: Int32? = nil, teamId: String? = nil) {
            self.label = label
            self.url = url
            self.position = position
            self.teamId = teamId
        }
    }
}
