public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTransitionFormDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var elements: [Datadog.IncidentTransitionFormElement]
        public var incidentState: String
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            elements: [Datadog.IncidentTransitionFormElement],
            incidentState: String,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.created = created
            self.elements = elements
            self.incidentState = incidentState
            self.modified = modified
        }
    }
}
