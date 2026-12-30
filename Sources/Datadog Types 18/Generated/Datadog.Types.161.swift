public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorUserTemplate: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var monitorDefinition: JSON?
        public var tags: [String]?
        public var templateVariables: [Datadog.MonitorUserTemplateTemplateVariablesItems]?
        public var title: String?
        public var version: Int64?
        public var versions: [Datadog.SimpleMonitorUserTemplate]?
        @Rest
        public var additional: [String: JSON]

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            monitorDefinition: JSON? = nil,
            tags: [String]? = nil,
            templateVariables: [Datadog.MonitorUserTemplateTemplateVariablesItems]? = nil,
            title: String? = nil,
            version: Int64? = nil,
            versions: [Datadog.SimpleMonitorUserTemplate]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.created = created
            self.description = description
            self.modified = modified
            self.monitorDefinition = monitorDefinition
            self.tags = tags
            self.templateVariables = templateVariables
            self.title = title
            self.version = version
            self.versions = versions
            self.additional = additional
        }
    }
}
