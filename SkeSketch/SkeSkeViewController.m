//
//  SkeSkeViewController.m
//  SkeSketch
//
//  Created by Yumenosuke Koukata on 12/1/12.
//  Copyright (c) 2012 Yumenosuke Koukata. All rights reserved.
//

#import "SkeSkeViewController.h"

@implementation SkeSkeViewController

@synthesize skeskeImage = _skeskeImage;

- (void)viewDidLoad {
	[super viewDidLoad];

	[_banner setDelegate:self];
	[_banner setHidden:YES];

	[alphaStepper setMinimumValue:.1f];
	[alphaStepper setMaximumValue:1.f];
	[alphaStepper setStepValue:.1f];
	[alphaStepper setValue:.5f];

	[skeskeView setImage:_skeskeImage];
	[skeskeView setContentMode:UIViewContentModeScaleAspectFill];
	[skeskeView setOpaque:NO];
	[skeskeView setBackgroundColor:[UIColor colorWithWhite:1.f alpha:.0f]];
	[skeskeView setAlpha:(CGFloat) [alphaStepper value]];
	[camPreview addSubview:skeskeView];


	device = [AVCaptureDevice defaultDeviceWithMediaType:AVMediaTypeVideo];
	[device lockForConfiguration:nil]; // to use torch light

	AVCaptureDeviceInput *deviceInput;
	deviceInput = [AVCaptureDeviceInput deviceInputWithDevice:device error:NULL];

	NSMutableDictionary *settings;
	AVCaptureVideoDataOutput *dataOutput;
	settings = [NSMutableDictionary dictionary];
	[settings setObject:[NSNumber numberWithInt:kCVPixelFormatType_32BGRA]
				 forKey:(id) kCVPixelBufferPixelFormatTypeKey];
	dataOutput = [[AVCaptureVideoDataOutput alloc] init];
	dataOutput.videoSettings = settings;
	[dataOutput setSampleBufferDelegate:self queue:dispatch_get_main_queue()];

	session = [[AVCaptureSession alloc] init];
	[session addInput:deviceInput];
	[session addOutput:dataOutput];
	[session startRunning];
}

- (void)viewDidAppear:(BOOL)animated {
	[[UIApplication sharedApplication] setIdleTimerDisabled:YES];
}

- (void)viewDidDisappear:(BOOL)animated {
	[[UIApplication sharedApplication] setIdleTimerDisabled:NO];
}

- (void)bannerView:(ADBannerView *)banner didFailToReceiveAdWithError:(NSError *)error {
	[banner setHidden:YES];
}

#ifndef DEBUG
-(void)bannerViewDidLoadAd:(ADBannerView *)banner
{
	[banner setHidden:NO];
}
#endif

- (void)captureOutput:(AVCaptureOutput *)captureOutput didOutputSampleBuffer:(CMSampleBufferRef)sampleBuffer fromConnection:(AVCaptureConnection *)connection {
	if (cameraPause) return;

	CVImageBufferRef buffer;
	buffer = CMSampleBufferGetImageBuffer(sampleBuffer);
	CVPixelBufferLockBaseAddress(buffer, 0);

	uint8_t *base;
	size_t width, height, bytesPerRow;
	base = CVPixelBufferGetBaseAddress(buffer);
	width = CVPixelBufferGetWidth(buffer);
	height = CVPixelBufferGetHeight(buffer);
	bytesPerRow = CVPixelBufferGetBytesPerRow(buffer);

	CGColorSpaceRef colorSpace;
	CGContextRef cgContext;
	colorSpace = CGColorSpaceCreateDeviceRGB();
	cgContext = CGBitmapContextCreate(base, width, height, 8, bytesPerRow, colorSpace,
			kCGBitmapByteOrder32Little | kCGImageAlphaPremultipliedFirst);
	CGColorSpaceRelease(colorSpace);

	CGImageRef cgImage;
	UIImage *image;
	cgImage = CGBitmapContextCreateImage(cgContext);
	image = [UIImage imageWithCGImage:cgImage scale:1.f orientation:UIImageOrientationRight];
	CGImageRelease(cgImage);
	CGContextRelease(cgContext);

	CVPixelBufferUnlockBaseAddress(buffer, 0);

	[camPreview setImage:image];
}

- (void)didReceiveMemoryWarning {
	[super didReceiveMemoryWarning];
	// Dispose of any resources that can be recreated.
}

- (IBAction)changedStepper:(UIStepper *)sender {
	[skeskeView setAlpha:(CGFloat) [sender value]];
}

- (IBAction)changedSegCtrl1:(UISegmentedControl *)sender {
	switch ([sender selectedSegmentIndex]) {
		case 0:
			[skeskeView setContentMode:UIViewContentModeScaleAspectFill];
			break;
		case 1:
			[skeskeView setContentMode:UIViewContentModeScaleAspectFit];
			break;
		default:
			break;
	}
}

- (IBAction)changeSegCtrl2:(UISegmentedControl *)sender {
	float tilt = 0.f;
	switch ([sender selectedSegmentIndex]) {
		case 0:
			tilt = 0.f;
			break;
		case 1:
			tilt = M_PI_2;
			break;
		default:
			break;
	}
	[skeskeView setTransform:CGAffineTransformMakeRotation(tilt)];
}

- (IBAction)changedSwitch3:(UISegmentedControl *)sender {
	BOOL is_iPad = [[[UIDevice currentDevice] model] hasPrefix:@"iPad"];

	switch ([sender selectedSegmentIndex]) {

		case 0:
			cameraPause = NO;
			if (!is_iPad) [device setTorchMode:AVCaptureTorchModeOff];
			break;

		case 1:
			cameraPause = NO;
			if (!is_iPad) [device setTorchMode:AVCaptureTorchModeOn];
			else
				[[[UIAlertView alloc] initWithTitle:@"Notice"
											message:@"Oops, iPad doesn't have flash light."
										   delegate:nil cancelButtonTitle:nil otherButtonTitles:@"OK", nil] show];
			break;

		case 2:
			cameraPause = YES;
			if (!is_iPad) [device setTorchMode:AVCaptureTorchModeOff];
			break;

		default:
			break;
	}
}

@end
