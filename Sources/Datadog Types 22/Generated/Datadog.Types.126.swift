public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsOnDemandHotspotsScalarResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CommitmentsOnDemandHotspotsScalarResponseAttributes
        public var id: String
        public let type: Datadog.CommitmentsOnDemandHotspotsScalarResponseData.TypeValue

        public init(attributes: Datadog.CommitmentsOnDemandHotspotsScalarResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .scalarResponse
        }

        private init(attributes: Datadog.CommitmentsOnDemandHotspotsScalarResponseAttributes, id: String, type: Datadog.CommitmentsOnDemandHotspotsScalarResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CommitmentsOnDemandHotspotsScalarResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CommitmentsOnDemandHotspotsScalarResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scalarResponse = "scalar_response"
    }
}
