# Events Spreadsheet Instructions

## File Location
Place your Excel file at: `config/website_events_spreadsheet.xlsx`

## Spreadsheet Structure

Create your Excel file with the following columns (in this exact order):

| month | announced | image | description | stripe_link |
|-------|-----------|-------|-------------|-------------|
| January | false | | | |
| February | true | feb-event.jpg | Join us for our February event! | https://buy.stripe.com/your-link |
| March | false | | | |
| April | true | april-event.jpg | Spring building session! | https://buy.stripe.com/your-link |

## Column Descriptions

1. **month** (Column A): The name of the month (e.g., "January", "February")
2. **announced** (Column B): 
   - Type `true` to activate the event (makes dropdown and ticket button work)
   - Type `false` to show "Coming Soon" (non-interactive)
3. **image** (Column C): 
   - Filename of the image (e.g., "event-photo.jpg")
   - Place images in `app/assets/images/` folder
   - Leave empty for placeholder
4. **description** (Column D): 
   - Event description text
   - This appears in the dropdown when event is announced
   - Leave empty for default placeholder text
5. **stripe_link** (Column E): 
   - Your Stripe payment link (e.g., "https://buy.stripe.com/...")
   - This is used for the "Get Tickets" button
   - Leave empty if not ready

## How to Use

1. Open `config/website_events_spreadsheet.xlsx` in Excel or Google Sheets
2. Edit the values in each row:
   - Change `false` to `true` in the `announced` column to activate an event
   - Add image filename in the `image` column
   - Add description text in the `description` column
   - Add Stripe link in the `stripe_link` column
3. Save the file
4. Refresh your website to see changes

## Notes

- The first row should be the header row (month, announced, image, description, stripe_link)
- Empty rows will be skipped
- If the spreadsheet file doesn't exist, the site will use default events
- Images must be placed in `app/assets/images/` folder before referencing them

