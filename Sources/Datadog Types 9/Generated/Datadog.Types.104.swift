public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveSearchCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var archiveId: String
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var query: String
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var rehydration: Datadog.ArchiveSearchCreateRehydration?

        public init(
            archiveId: String,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            query: String,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            rehydration: Datadog.ArchiveSearchCreateRehydration? = nil
        ) {
            self.archiveId = archiveId
            self.from = from
            self.name = name
            self.query = query
            self.to = to
            self.description = description
            self.rehydration = rehydration
        }
    }
}
