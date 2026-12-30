public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HamrOrgConnectionAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var hamrStatus: Int64
        public var isPrimary: Bool
        public var modifiedBy: String
        public var targetOrgDatacenter: String
        public var targetOrgName: String
        public var targetOrgUuid: String

        public init(hamrStatus: Int64, isPrimary: Bool, modifiedBy: String, targetOrgDatacenter: String, targetOrgName: String, targetOrgUuid: String) {
            self.hamrStatus = hamrStatus
            self.isPrimary = isPrimary
            self.modifiedBy = modifiedBy
            self.targetOrgDatacenter = targetOrgDatacenter
            self.targetOrgName = targetOrgName
            self.targetOrgUuid = targetOrgUuid
        }
    }
}
