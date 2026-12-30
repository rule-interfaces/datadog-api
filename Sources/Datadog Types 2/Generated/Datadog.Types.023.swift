public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePublishRequestRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String?

        public init(title: String, description: String? = nil) {
            self.title = title
            self.description = description
        }
    }
}
