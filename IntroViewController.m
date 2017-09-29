//
//  IntroViewController.m
//  SkeSketch
//
//  Created by Yumenosuke Koukata on 11/30/12.
//  Copyright (c) 2012 Yumenosuke Koukata. All rights reserved.
//

#import "IntroViewController.h"
#import "SkeSkeViewController.h"

@implementation IntroViewController

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil {
	self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
	if (self) {

	}
	return self;
}

- (void)viewDidLoad {
	[super viewDidLoad];

	[_banner setDelegate:self];
	[_banner setHidden:YES];
}

#ifndef DEBUG
-(void)bannerViewDidLoadAd:(ADBannerView *)banner
{
	[banner setHidden:NO];
}
#endif

- (void)bannerView:(ADBannerView *)banner didFailToReceiveAdWithError:(NSError *)error {
	[banner setHidden:YES];
}

- (void)didReceiveMemoryWarning {
	[super didReceiveMemoryWarning];
	// Dispose of any resources that can be recreated.
}

- (IBAction)touchedPhotoLibraryButton:(id)sender {
	UIImagePickerController *ctrl = [[UIImagePickerController alloc] init];
	[ctrl setDelegate:self];
	[ctrl setAllowsEditing:NO];
	[ctrl setSourceType:UIImagePickerControllerSourceTypePhotoLibrary];
	[self presentViewController:ctrl animated:YES completion:nil];
}

- (IBAction)touchedCameraButton:(id)sender {
	UIImagePickerController *ctrl = [[UIImagePickerController alloc] init];
	[ctrl setDelegate:self];
	[ctrl setAllowsEditing:NO];
	[ctrl setSourceType:UIImagePickerControllerSourceTypeCamera];
	[self presentViewController:ctrl animated:YES completion:nil];
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
	[[picker presentingViewController] dismissViewControllerAnimated:YES completion:nil];
}

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary *)info {
	chosenImage = [info objectForKey:UIImagePickerControllerOriginalImage];
	[self dismissViewControllerAnimated:YES completion:nil];
	[self performSegueWithIdentifier:@"didFinishPickingMedia" sender:self];
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
	if ([[segue identifier] isEqualToString:@"didFinishPickingMedia"]) {
		SkeSkeViewController *viewCtrl = (SkeSkeViewController *) [segue destinationViewController];
		[viewCtrl setSkeskeImage:chosenImage];
	}
}

@end
