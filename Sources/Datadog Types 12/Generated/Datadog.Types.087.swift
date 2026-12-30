public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationSimpleSearchDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.LLMObsExperimentationFilter
        public var contentPreview: Datadog.LLMObsExperimentationContentPreview?
        public var include: Datadog.LLMObsExperimentationInclude?
        public var page: Datadog.LLMObsExperimentationNumberPage?
        public var sort: [Datadog.LLMObsExperimentationSortField]?

        public init(
            filter: Datadog.LLMObsExperimentationFilter,
            contentPreview: Datadog.LLMObsExperimentationContentPreview? = nil,
            include: Datadog.LLMObsExperimentationInclude? = nil,
            page: Datadog.LLMObsExperimentationNumberPage? = nil,
            sort: [Datadog.LLMObsExperimentationSortField]? = nil
        ) {
            self.filter = filter
            self.contentPreview = contentPreview
            self.include = include
            self.page = page
            self.sort = sort
        }
    }
}
