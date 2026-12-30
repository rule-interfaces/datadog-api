public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMultipleRulesetsResponseDataAttributesRulesetsItemsRulesItems: Hashable, Sendable, JSON.Coded {
        public var arguments: [Datadog.GetMultipleRulesetsResponseDataAttributesRulesetsItemsRulesItemsArgumentsItems]
        public var category: String
        public var checksum: String
        public var code: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var description: String
        public var id: String
        public var isPublished: Bool
        public var isTesting: Bool
        public var language: String
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastUpdatedBy: String
        public var name: String
        public var severity: String
        public var shortDescription: String
        public var shouldUseAiFix: Bool
        public var tests: [Datadog.GetMultipleRulesetsResponseDataAttributesRulesetsItemsRulesItemsTestsItems]
        public var type: String
        public var cve: String?
        public var cwe: String?
        public var documentationUrl: String?
        public var entityChecked: String?
        public var regex: String?
        public var treeSitterQuery: String?

        public init(
            arguments: [Datadog.GetMultipleRulesetsResponseDataAttributesRulesetsItemsRulesItemsArgumentsItems],
            category: String,
            checksum: String,
            code: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            description: String,
            id: String,
            isPublished: Bool,
            isTesting: Bool,
            language: String,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedBy: String,
            name: String,
            severity: String,
            shortDescription: String,
            shouldUseAiFix: Bool,
            tests: [Datadog.GetMultipleRulesetsResponseDataAttributesRulesetsItemsRulesItemsTestsItems],
            type: String,
            cve: String? = nil,
            cwe: String? = nil,
            documentationUrl: String? = nil,
            entityChecked: String? = nil,
            regex: String? = nil,
            treeSitterQuery: String? = nil
        ) {
            self.arguments = arguments
            self.category = category
            self.checksum = checksum
            self.code = code
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.id = id
            self.isPublished = isPublished
            self.isTesting = isTesting
            self.language = language
            self.lastUpdatedAt = lastUpdatedAt
            self.lastUpdatedBy = lastUpdatedBy
            self.name = name
            self.severity = severity
            self.shortDescription = shortDescription
            self.shouldUseAiFix = shouldUseAiFix
            self.tests = tests
            self.type = type
            self.cve = cve
            self.cwe = cwe
            self.documentationUrl = documentationUrl
            self.entityChecked = entityChecked
            self.regex = regex
            self.treeSitterQuery = treeSitterQuery
        }
    }
}
