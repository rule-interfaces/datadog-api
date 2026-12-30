public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSnapshotTemplateVariable: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var prefix: String
        public var values: [String]

        public init(name: String, prefix: String, values: [String]) {
            self.name = name
            self.prefix = prefix
            self.values = values
        }
    }
}
