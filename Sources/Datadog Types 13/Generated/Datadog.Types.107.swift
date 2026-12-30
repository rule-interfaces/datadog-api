public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipInferenceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OwnershipInferenceAttributes
        public var id: String
        public let type: Datadog.OwnershipInferenceData.TypeValue

        public init(attributes: Datadog.OwnershipInferenceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ownershipInference
        }

        private init(attributes: Datadog.OwnershipInferenceAttributes, id: String, type: Datadog.OwnershipInferenceData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OwnershipInferenceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OwnershipInferenceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownershipInference = "ownership_inference"
    }
}
