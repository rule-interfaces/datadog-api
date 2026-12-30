import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionMeta: Hashable, Sendable, JSON.Coded {
        @Named("github-html-url")
        public var githubHtmlUrl: String?
        @Named("ingested-schema-version")
        public var ingestedSchemaVersion: String?
        @Named("ingestion-source")
        public var ingestionSource: String?
        @Named("last-modified-time")
        public var lastModifiedTime: String?
        public var origin: String?
        @Named("origin-detail")
        public var originDetail: String?
        public var warnings: [Datadog.ServiceDefinitionMetaWarnings]?

        public init(
            githubHtmlUrl: String? = nil,
            ingestedSchemaVersion: String? = nil,
            ingestionSource: String? = nil,
            lastModifiedTime: String? = nil,
            origin: String? = nil,
            originDetail: String? = nil,
            warnings: [Datadog.ServiceDefinitionMetaWarnings]? = nil
        ) {
            self.githubHtmlUrl = githubHtmlUrl
            self.ingestedSchemaVersion = ingestedSchemaVersion
            self.ingestionSource = ingestionSource
            self.lastModifiedTime = lastModifiedTime
            self.origin = origin
            self.originDetail = originDetail
            self.warnings = warnings
        }
    }
}
