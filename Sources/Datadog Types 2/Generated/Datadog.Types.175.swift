public import Coder
import Coder_Macros
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseIncludedRelatedIncidentAttributes: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("htmlURL")
        public var htmlUrl: String?
        public var provider: String?
        public var status: String?
        public var title: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, htmlUrl: String? = nil, provider: String? = nil, status: String? = nil, title: String? = nil) {
            self.createdAt = createdAt
            self.htmlUrl = htmlUrl
            self.provider = provider
            self.status = status
            self.title = title
        }
    }
}
