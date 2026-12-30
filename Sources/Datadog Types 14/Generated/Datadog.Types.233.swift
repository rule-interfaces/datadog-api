public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SBOMMetadata: Hashable, Sendable, JSON.Coded {
        public var authors: [Datadog.SBOMMetadataAuthor]?
        public var component: Datadog.SBOMMetadataComponent?
        public var timestamp: String?

        public init(authors: [Datadog.SBOMMetadataAuthor]? = nil, component: Datadog.SBOMMetadataComponent? = nil, timestamp: String? = nil) {
            self.authors = authors
            self.component = component
            self.timestamp = timestamp
        }
    }
}
