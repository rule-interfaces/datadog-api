public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMaintenanceRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var completedDescription: String
        public var inProgressDescription: String
        public var scheduledDescription: String
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var title: String
        public var componentsAffected: [Datadog.CreateMaintenanceRequestDataAttributesComponentsAffectedItems]?

        public init(
            completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            completedDescription: String,
            inProgressDescription: String,
            scheduledDescription: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            title: String,
            componentsAffected: [Datadog.CreateMaintenanceRequestDataAttributesComponentsAffectedItems]? = nil
        ) {
            self.completedDate = completedDate
            self.completedDescription = completedDescription
            self.inProgressDescription = inProgressDescription
            self.scheduledDescription = scheduledDescription
            self.startDate = startDate
            self.title = title
            self.componentsAffected = componentsAffected
        }
    }
}
