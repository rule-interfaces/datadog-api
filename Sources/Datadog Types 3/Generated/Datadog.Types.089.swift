public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExperimentV2RequestDataAttributesRelatedLinksItems: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var id: String?
        public var title: String?

        public init(url: String, id: String? = nil, title: String? = nil) {
            self.url = url
            self.id = id
            self.title = title
        }
    }
}
