public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConnectionRequestDataAttributesFieldsToUpdateItems: Hashable, Sendable, JSON.Coded {
        public var fieldId: String
        public var updatedDescription: String?
        public var updatedDisplayName: String?
        public var updatedFieldId: String?
        public var updatedGroups: [String]?

        public init(fieldId: String, updatedDescription: String? = nil, updatedDisplayName: String? = nil, updatedFieldId: String? = nil, updatedGroups: [String]? = nil) {
            self.fieldId = fieldId
            self.updatedDescription = updatedDescription
            self.updatedDisplayName = updatedDisplayName
            self.updatedFieldId = updatedFieldId
            self.updatedGroups = updatedGroups
        }
    }
}
