public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemRecommendedTestAttributes: Hashable, Sendable, JSON.Coded {
        public var config: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var source: String
        public var type: String
        public var resultId: String?
        public var sessionId: String?
        public var variantId: String?

        public init(
            config: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            source: String,
            type: String,
            resultId: String? = nil,
            sessionId: String? = nil,
            variantId: String? = nil
        ) {
            self.config = config
            self.createdAt = createdAt
            self.name = name
            self.source = source
            self.type = type
            self.resultId = resultId
            self.sessionId = sessionId
            self.variantId = variantId
        }
    }
}
