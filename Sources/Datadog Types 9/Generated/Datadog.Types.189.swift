public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisRequestRule: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var checksum: String
        public var code: String
        public var id: String
        public var language: String
        public var severity: String
        public var treeSitterQuery: String
        public var type: String
        public var arguments: [Datadog.AnalysisRequestRuleArgument]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var creationMessage: String?
        public var cve: String?
        public var cwe: String?
        public var description: String?
        public var documentationUrl: String?
        public var entityChecked: String?
        public var isPublished: Bool?
        public var isTesting: Bool?
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUpdatedBy: String?
        public var name: String?
        public var regex: String?
        public var shortDescription: String?
        public var shouldUseAiFix: Bool?
        public var tags: [String]?
        public var tests: [Datadog.AnalysisRequestRuleTest]?
        public var versionId: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(
            category: String,
            checksum: String,
            code: String,
            id: String,
            language: String,
            severity: String,
            treeSitterQuery: String,
            type: String,
            arguments: [Datadog.AnalysisRequestRuleArgument]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            creationMessage: String? = nil,
            cve: String? = nil,
            cwe: String? = nil,
            description: String? = nil,
            documentationUrl: String? = nil,
            entityChecked: String? = nil,
            isPublished: Bool? = nil,
            isTesting: Bool? = nil,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBy: String? = nil,
            name: String? = nil,
            regex: String? = nil,
            shortDescription: String? = nil,
            shouldUseAiFix: Bool? = nil,
            tags: [String]? = nil,
            tests: [Datadog.AnalysisRequestRuleTest]? = nil,
            versionId: Int64? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.category = category
            self.checksum = checksum
            self.code = code
            self.id = id
            self.language = language
            self.severity = severity
            self.treeSitterQuery = treeSitterQuery
            self.type = type
            self.arguments = arguments
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.creationMessage = creationMessage
            self.cve = cve
            self.cwe = cwe
            self.description = description
            self.documentationUrl = documentationUrl
            self.entityChecked = entityChecked
            self.isPublished = isPublished
            self.isTesting = isTesting
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.name = name
            self.regex = regex
            self.shortDescription = shortDescription
            self.shouldUseAiFix = shouldUseAiFix
            self.tags = tags
            self.tests = tests
            self.versionId = versionId
            self.additional = additional
        }
    }
}
