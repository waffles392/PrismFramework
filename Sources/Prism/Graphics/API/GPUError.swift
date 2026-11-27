import Foundation

/// errors that can occur during GPU device operations
public enum GPUError: Error, Equatable, Sendable {
    /// the provided window handle was nil
    case invalidWindow
    
    /// failed to create the SDL properties object
    case propertyCreationFailed(String)
    
    /// the requested GPU configuration is not supported on this device
    case unsupportedConfiguration(String)
    
    /// failed to create the GPU device
    case deviceCreationFailed(String)
    
    /// failed to claim the window for the GPU device
    case windowClaimFailed(String)
    
    /// the GPU device has been shut down and cannot be used
    case deviceShutdown
    
    /// failed to acquire a command buffer
    case commandBufferAcquisitionFailed(String)
    
    /// failed to acquire the swapchain texture
    case swapchainAcquisitionFailed(String)
    
    /// the window is minimized or occluded; no swapchain texture available
    case windowMinimized
    
    /// failed to create a GPU resource
    case resourceCreationFailed(String)
    
    /// failed to create a shader module
    case shaderCreationFailed(String)
    
    /// failed to create a graphics pipeline
    case pipelineCreationFailed(String)
    
    /// failed to begin a render or copy pass
    case passBeginFailed(String)
    
    /// failed to submit the command buffer
    case commandBufferSubmitFailed(String)
}

extension GPUError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .invalidWindow:
            "The GPU device was given no window."
        case .propertyCreationFailed(let reason):
            "SDL could not create the GPU properties: \(reason)"
        case .unsupportedConfiguration(let reason):
            "The requested GPU configuration is not supported: \(reason)"
        case .deviceCreationFailed(let reason):
            "The GPU device could not be created: \(reason)"
        case .windowClaimFailed(let reason):
            "The window could not be claimed by the GPU device: \(reason)"
        case .deviceShutdown:
            "The GPU device has been shut down."
        case .commandBufferAcquisitionFailed(let reason):
            "A command buffer could not be acquired: \(reason)"
        case .swapchainAcquisitionFailed(let reason):
            "The swapchain texture could not be acquired: \(reason)"
        case .windowMinimized:
            "The window is minimized or occluded, so there is no swapchain texture."
        case .resourceCreationFailed(let reason):
            "A GPU resource could not be created: \(reason)"
        case .shaderCreationFailed(let reason):
            "A shader module could not be created: \(reason)"
        case .pipelineCreationFailed(let reason):
            "A graphics pipeline could not be created: \(reason)"
        case .passBeginFailed(let reason):
            "A render or copy pass could not begin: \(reason)"
        case .commandBufferSubmitFailed(let reason):
            "The command buffer could not be submitted: \(reason)"
        }
    }
}