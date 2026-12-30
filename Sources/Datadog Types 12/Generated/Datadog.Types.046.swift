public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabRunUpdateDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ModelLabRunUpdateDataAttributesRequest
        public var id: String
        public let type: Datadog.ModelLabRunUpdateDataRequest.TypeValue

        public init(attributes: Datadog.ModelLabRunUpdateDataAttributesRequest, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .runs
        }

        private init(attributes: Datadog.ModelLabRunUpdateDataAttributesRequest, id: String, type: Datadog.ModelLabRunUpdateDataRequest.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ModelLabRunUpdateDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ModelLabRunUpdateDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case runs
    }
}
