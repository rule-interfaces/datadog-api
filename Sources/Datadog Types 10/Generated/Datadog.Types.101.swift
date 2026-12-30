public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataDeletionResponseItem: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DataDeletionResponseItemAttributes
        public var id: String
        public var type: String

        public init(attributes: Datadog.DataDeletionResponseItemAttributes, id: String, type: String) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
