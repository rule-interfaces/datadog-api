public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTemplateItem: Hashable, Sendable, JSON.Coded {
        public var clusteringInstructions: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var evpQueryPrefix: String
        public var id: String
        public var name: String
        public var scope: String
        public var template: String
        public var timeFrameDurationMs: Int64

        public init(
            clusteringInstructions: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            evpQueryPrefix: String,
            id: String,
            name: String,
            scope: String,
            template: String,
            timeFrameDurationMs: Int64
        ) {
            self.clusteringInstructions = clusteringInstructions
            self.createdAt = createdAt
            self.description = description
            self.evpQueryPrefix = evpQueryPrefix
            self.id = id
            self.name = name
            self.scope = scope
            self.template = template
            self.timeFrameDurationMs = timeFrameDurationMs
        }
    }
}
