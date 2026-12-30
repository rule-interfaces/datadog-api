public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSLOResponseDataAttributesFacets: Hashable, Sendable, JSON.Coded {
        public var allTags: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]?
        public var creatorName: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]?
        public var envTags: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]?
        public var serviceTags: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]?
        public var sloType: [Datadog.SearchSLOResponseDataAttributesFacetsObjectInt]?
        public var target: [Datadog.SearchSLOResponseDataAttributesFacetsObjectInt]?
        public var teamTags: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]?
        public var timeframe: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]?

        public init(
            allTags: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]? = nil,
            creatorName: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]? = nil,
            envTags: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]? = nil,
            serviceTags: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]? = nil,
            sloType: [Datadog.SearchSLOResponseDataAttributesFacetsObjectInt]? = nil,
            target: [Datadog.SearchSLOResponseDataAttributesFacetsObjectInt]? = nil,
            teamTags: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]? = nil,
            timeframe: [Datadog.SearchSLOResponseDataAttributesFacetsObjectString]? = nil
        ) {
            self.allTags = allTags
            self.creatorName = creatorName
            self.envTags = envTags
            self.serviceTags = serviceTags
            self.sloType = sloType
            self.target = target
            self.teamTags = teamTags
            self.timeframe = timeframe
        }
    }
}
