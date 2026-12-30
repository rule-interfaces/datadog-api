public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HamrOrgConnectionDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.HamrOrgConnectionAttributesRequest
        public var id: String
        public let type: Datadog.HamrOrgConnectionDataRequest.TypeValue

        public init(attributes: Datadog.HamrOrgConnectionAttributesRequest, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .hamrOrgConnections
        }

        private init(attributes: Datadog.HamrOrgConnectionAttributesRequest, id: String, type: Datadog.HamrOrgConnectionDataRequest.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.HamrOrgConnectionDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HamrOrgConnectionDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hamrOrgConnections = "hamr_org_connections"
    }
}
