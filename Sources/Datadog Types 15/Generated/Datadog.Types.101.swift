public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConnectionRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var fieldsToAdd: [Datadog.CreateConnectionRequestDataAttributesFieldsItems]?
        public var fieldsToDelete: [String]?
        public var fieldsToUpdate: [Datadog.UpdateConnectionRequestDataAttributesFieldsToUpdateItems]?
        public var name: String?

        public init(
            fieldsToAdd: [Datadog.CreateConnectionRequestDataAttributesFieldsItems]? = nil,
            fieldsToDelete: [String]? = nil,
            fieldsToUpdate: [Datadog.UpdateConnectionRequestDataAttributesFieldsToUpdateItems]? = nil,
            name: String? = nil
        ) {
            self.fieldsToAdd = fieldsToAdd
            self.fieldsToDelete = fieldsToDelete
            self.fieldsToUpdate = fieldsToUpdate
            self.name = name
        }
    }
}
