public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullAPIKeyAttributes: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var key: String?
        public var last4: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var privateActionRunnerEnrollEnabled: Bool?
        public var remoteConfigReadEnabled: Bool?

        public init(
            category: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            key: String? = nil,
            last4: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            privateActionRunnerEnrollEnabled: Bool? = nil,
            remoteConfigReadEnabled: Bool? = nil
        ) {
            self.category = category
            self.createdAt = createdAt
            self.dateLastUsed = dateLastUsed
            self.key = key
            self.last4 = last4
            self.modifiedAt = modifiedAt
            self.name = name
            self.privateActionRunnerEnrollEnabled = privateActionRunnerEnrollEnabled
            self.remoteConfigReadEnabled = remoteConfigReadEnabled
        }
    }
}
