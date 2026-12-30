public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceTemplateDataAttributes: Hashable, Sendable, JSON.Coded {
        public var completedDescription: String?
        public var componentIds: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inProgressDescription: String?
        public var maintenanceTitle: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var scheduledDescription: String?

        public init(
            completedDescription: String? = nil,
            componentIds: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inProgressDescription: String? = nil,
            maintenanceTitle: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            scheduledDescription: String? = nil
        ) {
            self.completedDescription = completedDescription
            self.componentIds = componentIds
            self.createdAt = createdAt
            self.inProgressDescription = inProgressDescription
            self.maintenanceTitle = maintenanceTitle
            self.modifiedAt = modifiedAt
            self.name = name
            self.scheduledDescription = scheduledDescription
        }
    }
}
