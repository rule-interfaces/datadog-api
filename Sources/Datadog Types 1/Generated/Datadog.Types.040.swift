public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateAttributesAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: [String]]

        public init(attributes: [String: [String]]) {
            self.attributes = attributes
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateDescriptionAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String

        public init(description: String) {
            self.description = description
        }
    }
}
