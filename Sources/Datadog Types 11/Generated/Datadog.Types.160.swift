public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var datastoreConfig: Datadog.FormDatastoreConfigAttributes?
        public var description: String?
        public var name: String?

        public init(datastoreConfig: Datadog.FormDatastoreConfigAttributes? = nil, description: String? = nil, name: String? = nil) {
            self.datastoreConfig = datastoreConfig
            self.description = description
            self.name = name
        }
    }
}
