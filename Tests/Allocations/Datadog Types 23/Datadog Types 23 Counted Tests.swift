#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import Datadog_Types_1
    import Datadog_Types_15
    import Datadog_Types_18
    import Datadog_Types_21
    import Datadog_Types_23
    import Datadog_Types_8
    import IETF_RFC_3339
    import Testing

    extension Allocations {
        @Test
        func `Pruned trace response`() throws {
            let moment = try IETF.RFC.`3339`.DateTime("2026-01-01T00:00:00Z")
            let time = Coder::Coder.Text(moment, write: { _ in "2026-01-01T00:00:00Z" })
            let root = Datadog.SummarizedSpan(
                children: [],
                durationSeconds: 1,
                endTime: time,
                error: 0,
                hiddenChildSpansCount: 0,
                meta: [:],
                metrics: [:],
                name: "request",
                parentId: 0,
                resource: "home",
                service: "web",
                spanId: 1,
                spanKind: "server",
                startTime: time
            )
            let trace = Datadog.SummarizedTrace(root: root, traceId: "invented")
            let attributes = Datadog.PrunedTraceAttributes(isTruncated: false, sizeBytes: 1, summarizedTrace: trace)
            let data = Datadog.PrunedTraceData(attributes: attributes, id: "invented")
            Self.record("Datadog.PrunedTraceResponse.init(data:)", expected: 0) { Benchmark.consume(Datadog.PrunedTraceResponse(data: data)) }
        }
    }
#endif
