public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipInferenceListData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OwnershipInferenceListAttributes
        public var id: String
        public let type: Datadog.OwnershipInferenceListData.TypeValue

        public init(attributes: Datadog.OwnershipInferenceListAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ownershipInferences
        }

        private init(attributes: Datadog.OwnershipInferenceListAttributes, id: String, type: Datadog.OwnershipInferenceListData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OwnershipInferenceListData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OwnershipInferenceListData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownershipInferences = "ownership_inferences"
    }
}
