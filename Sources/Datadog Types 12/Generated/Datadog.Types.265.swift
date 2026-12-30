public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCIndicatorDetailed: Hashable, Sendable, JSON.Coded {
        public var additionalData: JSON?
        public var asCidrBlock: String?
        public var asGeo: Datadog.IoCGeoLocation?
        public var asNumber: String?
        public var asOrganization: String?
        public var asType: String?
        public var benignSources: [Datadog.IoCSource]?
        public var categories: [String]?
        public var criticalAssets: [String]?
        public var firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hosts: [String]?
        public var id: String?
        public var indicator: String?
        public var indicatorType: String?
        public var isMuted: Bool?
        public var lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var logMatches: Int64?
        public var logSources: [String]?
        public var mAsType: Datadog.IoCIndicatorDetailed.MAsType?
        public var mPersistence: Datadog.IoCIndicatorDetailed.MPersistence?
        public var mSignal: Datadog.IoCIndicatorDetailed.MSignal?
        public var mSources: Datadog.IoCIndicatorDetailed.MSources?
        public var maliciousSources: [Datadog.IoCSource]?
        public var matchedOcsfFields: [String]?
        public var maxTrustScore: Datadog.IoCIndicatorDetailed.MaxTrustScore?
        public var muteReason: String?
        public var muteScope: String?
        public var score: Double?
        public var services: [String]?
        public var signalMatches: Int64?
        public var signalSeverity: [Datadog.IoCSignalSeverityCount]?
        public var signalTier: Int64?
        public var suspiciousSources: [Datadog.IoCSource]?
        public var tags: [String]?
        public var triageHistory: [Datadog.IoCTriageEvent]?
        public var triageState: Datadog.IoCIndicatorDetailed.TriageState?
        public var triagedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var triagedBy: String?
        public var users: [String: [String]]?

        public init(
            additionalData: JSON? = nil,
            asCidrBlock: String? = nil,
            asGeo: Datadog.IoCGeoLocation? = nil,
            asNumber: String? = nil,
            asOrganization: String? = nil,
            asType: String? = nil,
            benignSources: [Datadog.IoCSource]? = nil,
            categories: [String]? = nil,
            criticalAssets: [String]? = nil,
            firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hosts: [String]? = nil,
            id: String? = nil,
            indicator: String? = nil,
            indicatorType: String? = nil,
            isMuted: Bool? = nil,
            lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            logMatches: Int64? = nil,
            logSources: [String]? = nil,
            mAsType: Datadog.IoCIndicatorDetailed.MAsType? = nil,
            mPersistence: Datadog.IoCIndicatorDetailed.MPersistence? = nil,
            mSignal: Datadog.IoCIndicatorDetailed.MSignal? = nil,
            mSources: Datadog.IoCIndicatorDetailed.MSources? = nil,
            maliciousSources: [Datadog.IoCSource]? = nil,
            matchedOcsfFields: [String]? = nil,
            maxTrustScore: Datadog.IoCIndicatorDetailed.MaxTrustScore? = nil,
            muteReason: String? = nil,
            muteScope: String? = nil,
            score: Double? = nil,
            services: [String]? = nil,
            signalMatches: Int64? = nil,
            signalSeverity: [Datadog.IoCSignalSeverityCount]? = nil,
            signalTier: Int64? = nil,
            suspiciousSources: [Datadog.IoCSource]? = nil,
            tags: [String]? = nil,
            triageHistory: [Datadog.IoCTriageEvent]? = nil,
            triageState: Datadog.IoCIndicatorDetailed.TriageState? = nil,
            triagedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            triagedBy: String? = nil,
            users: [String: [String]]? = nil
        ) {
            self.additionalData = additionalData
            self.asCidrBlock = asCidrBlock
            self.asGeo = asGeo
            self.asNumber = asNumber
            self.asOrganization = asOrganization
            self.asType = asType
            self.benignSources = benignSources
            self.categories = categories
            self.criticalAssets = criticalAssets
            self.firstSeen = firstSeen
            self.hosts = hosts
            self.id = id
            self.indicator = indicator
            self.indicatorType = indicatorType
            self.isMuted = isMuted
            self.lastSeen = lastSeen
            self.logMatches = logMatches
            self.logSources = logSources
            self.mAsType = mAsType
            self.mPersistence = mPersistence
            self.mSignal = mSignal
            self.mSources = mSources
            self.maliciousSources = maliciousSources
            self.matchedOcsfFields = matchedOcsfFields
            self.maxTrustScore = maxTrustScore
            self.muteReason = muteReason
            self.muteScope = muteScope
            self.score = score
            self.services = services
            self.signalMatches = signalMatches
            self.signalSeverity = signalSeverity
            self.signalTier = signalTier
            self.suspiciousSources = suspiciousSources
            self.tags = tags
            self.triageHistory = triageHistory
            self.triageState = triageState
            self.triagedAt = triagedAt
            self.triagedBy = triagedBy
            self.users = users
        }
    }
}

extension Datadog.IoCIndicatorDetailed.MAsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAISE_SCORE": .raiseScore
            case "LOWER_SCORE": .lowerScore
            case "NO_EFFECT": .noEffect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raiseScore: "RAISE_SCORE"
        case .lowerScore: "LOWER_SCORE"
        case .noEffect: "NO_EFFECT"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicatorDetailed.MPersistence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAISE_SCORE": .raiseScore
            case "LOWER_SCORE": .lowerScore
            case "NO_EFFECT": .noEffect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raiseScore: "RAISE_SCORE"
        case .lowerScore: "LOWER_SCORE"
        case .noEffect: "NO_EFFECT"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicatorDetailed.MSignal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAISE_SCORE": .raiseScore
            case "LOWER_SCORE": .lowerScore
            case "NO_EFFECT": .noEffect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raiseScore: "RAISE_SCORE"
        case .lowerScore: "LOWER_SCORE"
        case .noEffect: "NO_EFFECT"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicatorDetailed.MSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAISE_SCORE": .raiseScore
            case "LOWER_SCORE": .lowerScore
            case "NO_EFFECT": .noEffect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raiseScore: "RAISE_SCORE"
        case .lowerScore: "LOWER_SCORE"
        case .noEffect: "NO_EFFECT"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicatorDetailed.MaxTrustScore {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAISE_SCORE": .raiseScore
            case "LOWER_SCORE": .lowerScore
            case "NO_EFFECT": .noEffect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raiseScore: "RAISE_SCORE"
        case .lowerScore: "LOWER_SCORE"
        case .noEffect: "NO_EFFECT"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicatorDetailed.TriageState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_reviewed": .notReviewed
            case "reviewed": .reviewed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notReviewed: "not_reviewed"
        case .reviewed: "reviewed"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCIndicatorDetailed {
    public enum MAsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raiseScore
        case lowerScore
        case noEffect
        case other(String)
    }
}

extension Datadog.IoCIndicatorDetailed {
    public enum MPersistence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raiseScore
        case lowerScore
        case noEffect
        case other(String)
    }
}

extension Datadog.IoCIndicatorDetailed {
    public enum MSignal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raiseScore
        case lowerScore
        case noEffect
        case other(String)
    }
}

extension Datadog.IoCIndicatorDetailed {
    public enum MSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raiseScore
        case lowerScore
        case noEffect
        case other(String)
    }
}

extension Datadog.IoCIndicatorDetailed {
    public enum MaxTrustScore: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raiseScore
        case lowerScore
        case noEffect
        case other(String)
    }
}

extension Datadog.IoCIndicatorDetailed {
    public enum TriageState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notReviewed
        case reviewed
        case other(String)
    }
}
