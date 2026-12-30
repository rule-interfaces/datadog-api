public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceDataAttributesUpdatesItems: Hashable, Sendable, JSON.Coded {
        public var componentsAffected: [Datadog.MaintenanceDataAttributesUpdatesItemsComponentsAffectedItems]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var manualTransition: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?

        public init(
            componentsAffected: [Datadog.MaintenanceDataAttributesUpdatesItemsComponentsAffectedItems]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            manualTransition: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: String? = nil
        ) {
            self.componentsAffected = componentsAffected
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.manualTransition = manualTransition
            self.modifiedAt = modifiedAt
            self.startedAt = startedAt
            self.status = status
        }
    }
}
