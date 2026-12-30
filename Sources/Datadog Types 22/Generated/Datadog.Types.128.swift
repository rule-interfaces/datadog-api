public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsUtilizationScalarResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CommitmentsUtilizationScalarResponseAttributes
        public var id: String
        public let type: Datadog.CommitmentsUtilizationScalarResponseData.TypeValue

        public init(attributes: Datadog.CommitmentsUtilizationScalarResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .scalarResponse
        }

        private init(attributes: Datadog.CommitmentsUtilizationScalarResponseAttributes, id: String, type: Datadog.CommitmentsUtilizationScalarResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CommitmentsUtilizationScalarResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CommitmentsUtilizationScalarResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scalarResponse = "scalar_response"
    }
}
