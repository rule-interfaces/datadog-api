public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTypeAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var configuration: Datadog.IncidentTypeConfiguration?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?
        public var isDefault: Bool?
        @Named("lastModifiedBy")
        public var lastModifiedBy: String?
        @Named("modifiedAt")
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var prefix: String?

        public init(
            name: String,
            configuration: Datadog.IncidentTypeConfiguration? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            isDefault: Bool? = nil,
            lastModifiedBy: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            prefix: String? = nil
        ) {
            self.name = name
            self.configuration = configuration
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.isDefault = isDefault
            self.lastModifiedBy = lastModifiedBy
            self.modifiedAt = modifiedAt
            self.prefix = prefix
        }
    }
}
