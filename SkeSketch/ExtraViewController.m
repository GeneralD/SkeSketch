//
//  ExtraViewController.m
//  SkeSketch
//
//  Created by Yumenosuke Koukata on 12/3/12.
//  Copyright (c) 2012 Yumenosuke Koukata. All rights reserved.
//

#import "ExtraViewController.h"
#import "SkeSkeViewController.h"

@implementation ExtraViewController

- (id)initWithStyle:(UITableViewStyle)style {
	self = [super initWithStyle:style];
	if (self) {

	}
	return self;
}

- (void)viewDidLoad {
	items = [NSDictionary dictionaryWithObjectsAndKeys:
			@"DessinScaleB.png", @"Dessin Scale B",
			@"DessinScaleF.png", @"Dessin Scale F",
			@"RedSheet.png", @"Red Sheet",
			@"GreenSheet.png", @"Green Sheet",
			nil];

	keys = [items allKeys];
	keys = [keys sortedArrayUsingSelector:@selector(localizedCaseInsensitiveCompare:)];

	[super viewDidLoad];

	// Uncomment the following line to preserve selection between presentations.
	// self.clearsSelectionOnViewWillAppear = NO;

	// Uncomment the following line to display an Edit button in the navigation bar for this view controller.
	// self.navigationItem.rightBarButtonItem = self.editButtonItem;
}

- (void)didReceiveMemoryWarning {
	[super didReceiveMemoryWarning];
	// Dispose of any resources that can be recreated.
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
	return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
	return [keys count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
	static NSString *CellIdentifier = @"Cell";
	UITableViewCell *cell;
//	cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier forIndexPath:indexPath];
	if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier];
	NSString *text = (NSString *) [keys objectAtIndex:[indexPath row]];
	[[cell textLabel] setText:text];

	return cell;
}

/*
// Override to support conditional editing of the table view.
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    // Return NO if you do not want the specified item to be editable.
    return YES;
}
*/

/*
// Override to support editing the table view.
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        // Delete the row from the data source
        [tableView deleteRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationFade];
    }
    else if (editingStyle == UITableViewCellEditingStyleInsert) {
        // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
    }
}
*/

/*
// Override to support rearranging the table view.
- (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)fromIndexPath toIndexPath:(NSIndexPath *)toIndexPath
{
}
*/

/*
// Override to support conditional rearranging of the table view.
- (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath
{
    // Return NO if you do not want the item to be re-orderable.
    return YES;
}
*/

#pragma mark - Table view delegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
	chosenItem = [items objectForKey:[keys objectAtIndex:[indexPath row]]];
	[self dismissViewControllerAnimated:YES completion:nil];
	[self performSegueWithIdentifier:@"didFinishSelectExtra" sender:self];
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
	if ([[segue identifier] isEqualToString:@"didFinishSelectExtra"]) {
		SkeSkeViewController *viewCtrl = (SkeSkeViewController *) [segue destinationViewController];
		[viewCtrl setSkeskeImage:[UIImage imageNamed:chosenItem]];
	}
}

@end
