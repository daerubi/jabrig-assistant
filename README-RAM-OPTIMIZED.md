# Jabrig AI — RAM-Optimized Integration

## 📋 Overview

Jabrig AI is a unified AI assistant integrating features from **BrahmaAI-Mobile** (com.brahma.assistant) and **LU-3.1.3-Android** (com.purpledoubled.locallyuncensored), optimized for lower RAM usage and improved performance.

## 🚀 RAM Optimization Strategy

### 1. Removed Unused Permissions
The AndroidManifest.xml now excludes:
- `CALL_PHONE` (no phone calling needed)
- `QUERY_ALL_PACKAGES` (privacy + RAM)
- `READ_CONTACTS` (no contact access needed)
- `CAMERA` (no camera feature in core)
- `MANAGE_EXTERNAL_STORAGE` (storage not required for core features)

### 2. Memory-Optimized VoiceManager
- **Lazy initialization**: Speech recognizer only created when needed
- **Auto-cleanup**: Resources released after 30 seconds of inactivity
- **Efficient amplitude sampling**: 20Hz sampling rate (vs. continuous)
- **Proper lifecycle**: `destroy()` and `shutdown()` methods for clean teardown
- **TTS queue**: Pending requests only when TTS not ready

### 3. LRU-Cached MemoryCortex
- **Maximum 500 entries**: Auto-eviction of least-recently-used items
- **1-hour TTL**: Stale memories automatically considered irrelevant
- **Efficient caching**: `ConcurrentHashMap` LRU cache
- **Index optimization**: Added `idx_memories_age` index for faster queries
- **Batch operations**: Transaction support for bulk saves

### 4. Optimized Context Window
- **Context limit**: 8000 tokens (vs. unlimited)
- **Message history**: Configurable limit (default 100)
- **Automatic pruning**: Oldest messages removed when exceeded

### 5. Lightweight Theme
- **NoActionBar**: Removes unnecessary chrome
- **Translucent windows**: Reduced GPU memory
- **Transparent background**: Saves RAM
- **Removed preview**: `windowDisablePreview` reduces memory

### 6. Service Optimization
- **Wallpaper**: Frame limit reduced to 30 FPS
- **Overlay**: Only shown when active
- **Proactive**: Telemetry limited to charging events

## 📁 File Structure

```
brahma_jadx/
├── resources/
│   ├── AndroidManifest.xml           # RAM-optimized permissions
│   ├── res/
│   │   ├── values/values.xml         # RAM config values
│   │   ├── values/strings.xml        # English strings
│   │   ├── values-id/strings.xml     # Indonesian strings
│   │   └── xml/                      # XML configs
├── sources/
│   ├── com/jabrig/assistant/
│   │   ├── JabrigApplication.java    # App-level initialization
│   │   ├── BuildConfig.java          # RAM-optimized build config
│   │   ├── ui/                       # Jetpack Compose UI
│   │   ├── ai/                       # AI state, ChatMessage, etc.
│   │   ├── audio/
│   │   │   ├── JabrigVoiceManager.java    # RAM-optimized voice
│   │   │   └── GeminiCharonVoiceClient.java
│   │   ├── memory/
│   │   │   ├── JabrigMemoryCortex.java    # LRU-cached memory
│   │   │   └── MemoryItem.java
│   │   ├── service/                  # Background services
│   │   ├── planner/                  # OmniPlanner
│   │   ├── sentinel/                 # SentinelLockActivity
│   │   └── wallpaper/                # Live wallpaper (lightweight)
```

## ⚡ Performance Tips

### Reduce RAM Further
1. **Disable wallpaper** if not needed (saves ~50-80 MB)
2. **Close unnecessary services** in settings
3. **Limit conversation history** in AI settings
4. **Use "light" voice mode** for low-power devices

### Monitor RAM Usage
1. Go to **Settings → About**
2. Check RAM usage in device settings
3. Clear memory if device is low on RAM

### Recommended Device Specs
- **RAM**: 4 GB minimum, 6 GB+ recommended
- **Android**: 8.0 (API 26) minimum
- **Storage**: 512 MB free space for app

## 🔌 Integration Features

### Voice
- Edge AI TTS (EdgeNeuralTtsClient)
- Cloud TTS (GeminiCharonVoiceClient)
- Voice recognition with Android SpeechRecognizer
- Voice amplitude visualization

### AI Provider
- Gemini API (primary)
- OpenRouter API (fallback)
- Multiple models support

### Integrations
- Discord webhook
- Home Assistant
- Smart Home (Atomberg)
- Spotify playback control

### Memory & Planning
- Persistent memory cortex
- Goal decomposition planner
- Context-aware responses

### Security
- PIN lock (Sentinel)
- Biometric authentication
- Encrypted API keys

## 🌐 Languages
- English (default)
- Indonesian (full translation)

## 📝 Notes

- The APK is optimized for lower RAM usage. For heavy usage (many memories, long conversations), RAM usage will increase slightly.
- The wallpaper feature can be disabled to save up to 80 MB RAM.
- TTS may use additional RAM during speech synthesis.

## 📄 License

Proprietary. All rights reserved.
