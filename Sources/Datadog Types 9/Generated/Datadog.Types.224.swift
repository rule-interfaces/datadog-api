public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnerabilityAdvisory: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastModificationDate: String?
        public var publishDate: String?

        public init(id: String, lastModificationDate: String? = nil, publishDate: String? = nil) {
            self.id = id
            self.lastModificationDate = lastModificationDate
            self.publishDate = publishDate
        }
    }
}
