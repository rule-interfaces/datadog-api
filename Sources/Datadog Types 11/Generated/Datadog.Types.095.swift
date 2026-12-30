public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HamrOrgConnectionDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.HamrOrgConnectionAttributesResponse
        public var id: String
        public let type: Datadog.HamrOrgConnectionDataResponse.TypeValue

        public init(attributes: Datadog.HamrOrgConnectionAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .hamrOrgConnections
        }

        private init(attributes: Datadog.HamrOrgConnectionAttributesResponse, id: String, type: Datadog.HamrOrgConnectionDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.HamrOrgConnectionDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HamrOrgConnectionDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hamrOrgConnections = "hamr_org_connections"
    }
}
