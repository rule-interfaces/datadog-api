public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCostsFileUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomCostsFileUpdateAttributes
        public var id: String
        public let type: Datadog.CustomCostsFileUpdateData.TypeValue

        public init(attributes: Datadog.CustomCostsFileUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .costMetadata
        }

        private init(attributes: Datadog.CustomCostsFileUpdateAttributes, id: String, type: Datadog.CustomCostsFileUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CustomCostsFileUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomCostsFileUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costMetadata = "cost_metadata"
    }
}
