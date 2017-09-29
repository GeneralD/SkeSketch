//
//  SkeSkeViewController.h
//  SkeSketch
//
//  Created by Yumenosuke Koukata on 12/1/12.
//  Copyright (c) 2012 Yumenosuke Koukata. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <iAd/iAd.h>
#import <AVFoundation/AVFoundation.h>
#import <CoreVideo/CoreVideo.h>
#import <CoreMedia/CoreMedia.h>

@interface SkeSkeViewController : UIViewController
		<ADBannerViewDelegate, AVCaptureVideoDataOutputSampleBufferDelegate> {

	AVCaptureDevice *device;
	AVCaptureSession *session;
	UIImage *_skeskeImage;
	__weak IBOutlet UIImageView *skeskeView;
	__weak IBOutlet UIImageView *camPreview;
	__weak IBOutlet UIStepper *alphaStepper;
	__weak IBOutlet ADBannerView *_banner;

	BOOL cameraPause;
}

@property (nonatomic, readwrite) UIImage *skeskeImage;

@end
