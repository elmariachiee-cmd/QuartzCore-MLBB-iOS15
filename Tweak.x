#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

// iPhone 7 has a 60 Hz display. This hook only clamps requests above
// 60 FPS; it does not unlock FPS, improve GPU throughput, or force 60 FPS.
%hook CADisplayLink

- (void)setPreferredFramesPerSecond:(NSInteger)framesPerSecond {
    if (framesPerSecond > 60) {
        framesPerSecond = 60;
    }

    %orig(framesPerSecond);
}

%end
