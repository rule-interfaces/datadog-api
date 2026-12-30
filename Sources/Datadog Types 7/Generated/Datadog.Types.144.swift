public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyConfigurationAttributes: Hashable, Sendable, JSON.Coded {
        public var configurationSchema: JSON
        public var `default`: Bool
        public var values: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: String?
        public var version: Int64?

        public init(
            configurationSchema: JSON,
            default: Bool,
            values: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: String? = nil,
            version: Int64? = nil
        ) {
            self.configurationSchema = configurationSchema
            self.`default` = `default`
            self.values = values
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.version = version
        }
    }
}
