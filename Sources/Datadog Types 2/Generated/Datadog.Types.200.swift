public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdsqlTabularQueryColumn: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var values: [JSON]

        public init(name: String, type: String, values: [JSON]) {
            self.name = name
            self.type = type
            self.values = values
        }
    }
}
