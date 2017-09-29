//
//  IntroViewController.h
//  SkeSketch
//
//  Created by Yumenosuke Koukata on 11/30/12.
//  Copyright (c) 2012 Yumenosuke Koukata. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <iAd/iAd.h>

@interface IntroViewController : UIViewController
<ADBannerViewDelegate, UINavigationControllerDelegate, UIImagePickerControllerDelegate> {
	
	UIImage* chosenImage;
	__weak IBOutlet ADBannerView* _banner;
}

@end
