public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelineEventPreviousPipeline: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var url: String?

        public init(id: String, url: String? = nil) {
            self.id = id
            self.url = url
        }
    }
}
