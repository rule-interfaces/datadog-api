public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectFlagSuggestionAttributes: Hashable, Sendable, JSON.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishFormDataAttributes: Hashable, Sendable, JSON.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}
