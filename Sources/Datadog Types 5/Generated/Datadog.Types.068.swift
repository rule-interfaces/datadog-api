public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowAttributes: Hashable, Sendable, JSON.Coded {
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var query: String
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String?
        public var updatedBy: String?

        public init(
            endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            query: String,
            startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String? = nil,
            updatedBy: String? = nil
        ) {
            self.endAt = endAt
            self.name = name
            self.query = query
            self.startAt = startAt
            self.createdBy = createdBy
            self.updatedBy = updatedBy
        }
    }
}
