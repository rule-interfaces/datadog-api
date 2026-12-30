public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}
