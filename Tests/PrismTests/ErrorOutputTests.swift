import Testing

@testable import Diagnostics

@Test func errorOutputRendersPlainText() {
    let output = ErrorOutput.render(
        "failed to start the renderer", cause: "the GPU device could not be created", color: false)

    #expect(
        output == """
            error: failed to start the renderer
              cause: the GPU device could not be created

            """)
}

@Test func errorOutputRendersColor() {
    let output = ErrorOutput.render(
        "failed to start the renderer", cause: "the GPU device could not be created", color: true)

    #expect(output.contains("\u{001B}[1;31merror\u{001B}[0m"))
    #expect(output.contains("\u{001B}[1mfailed to start the renderer\u{001B}[0m"))
    #expect(output.contains("\u{001B}[2mcause:\u{001B}[0m"))
    #expect(!output.contains("\u{001B}[33m"))
}
