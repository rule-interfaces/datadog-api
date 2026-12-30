public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlueprintAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var definition: JSON
        public var description: String
        public var name: String
        public var slug: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var embeddedDatastoreBlueprints: JSON?
        public var embeddedNativeActions: [JSON]?
        public var embeddedWorkflowBlueprints: JSON?
        public var integrationId: String?
        public var mockedOutputs: JSON?
        public var tags: [String]?
        public var tileBackground: String?
        public var tileIconActionFqn: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            definition: JSON,
            description: String,
            name: String,
            slug: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            embeddedDatastoreBlueprints: JSON? = nil,
            embeddedNativeActions: [JSON]? = nil,
            embeddedWorkflowBlueprints: JSON? = nil,
            integrationId: String? = nil,
            mockedOutputs: JSON? = nil,
            tags: [String]? = nil,
            tileBackground: String? = nil,
            tileIconActionFqn: String? = nil
        ) {
            self.createdAt = createdAt
            self.definition = definition
            self.description = description
            self.name = name
            self.slug = slug
            self.updatedAt = updatedAt
            self.embeddedDatastoreBlueprints = embeddedDatastoreBlueprints
            self.embeddedNativeActions = embeddedNativeActions
            self.embeddedWorkflowBlueprints = embeddedWorkflowBlueprints
            self.integrationId = integrationId
            self.mockedOutputs = mockedOutputs
            self.tags = tags
            self.tileBackground = tileBackground
            self.tileIconActionFqn = tileIconActionFqn
        }
    }
}
