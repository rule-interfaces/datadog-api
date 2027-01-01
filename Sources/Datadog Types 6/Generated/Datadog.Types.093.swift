public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialAPIKeyAttributes: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var createdAt: String?
        public var dateLastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var last4: String?
        public var modifiedAt: String?
        public var name: String?
        public var privateActionRunnerEnrollEnabled: Bool?
        public var remoteConfigReadEnabled: Bool?

        public init(
            category: String? = nil,
            createdAt: String? = nil,
            dateLastUsed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            last4: String? = nil,
            modifiedAt: String? = nil,
            name: String? = nil,
            privateActionRunnerEnrollEnabled: Bool? = nil,
            remoteConfigReadEnabled: Bool? = nil
        ) {
            self.category = category
            self.createdAt = createdAt
            self.dateLastUsed = dateLastUsed
            self.last4 = last4
            self.modifiedAt = modifiedAt
            self.name = name
            self.privateActionRunnerEnrollEnabled = privateActionRunnerEnrollEnabled
            self.remoteConfigReadEnabled = remoteConfigReadEnabled
        }
    }
}
