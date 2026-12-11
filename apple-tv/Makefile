.PHONY: test build archive-check testflight ipa clean

test:            ## unit tests for the platform-independent core
	swift test

build:           ## unsigned simulator build
	xcodebuild -project FlipOff.xcodeproj -scheme FlipOff -sdk appletvsimulator \
	  -destination 'generic/platform=tvOS Simulator' CODE_SIGNING_ALLOWED=NO build

archive-check:   ## unsigned device archive (checks the release build compiles)
	xcodebuild archive -project FlipOff.xcodeproj -scheme FlipOff -configuration Release \
	  -destination 'generic/platform=tvOS' -archivePath build/check.xcarchive CODE_SIGNING_ALLOWED=NO

testflight:      ## archive, sign and upload to App Store Connect (needs APPLE_TEAM_ID)
	scripts/release.sh upload

ipa:             ## archive and export a signed .ipa without uploading
	scripts/release.sh export

clean:
	rm -rf build
