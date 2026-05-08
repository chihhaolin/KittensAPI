Building a kittens API
This is a fast and straightforward project where you’ll set up a Rails app to be a data-producing API… which is just a fancy way of saying that all your controller methods will render data instead of HTML. Consider this a drill in quickly building a pure vanilla RESTful resource. We won’t be working with an external API until the next project.

Assignment
We’ll start by building our Kitten application to work normally in the browser with HTML.

Set up a new Rails application (odin-kittens) and Git repo.
Update the README to describe the application and link back to this project.
Build a Kitten model with attributes of :name, :age, :cuteness, and :softness.
Build a KittensController and :kittens routes for all 7 RESTful actions.
Set your default route to kittens#index.
Fill out each of your controller actions and their corresponding views to display a very basic HTML page – #index should just list all Kittens, #show should display a single Kitten, #new should render a Kitten creation form, #edit should use the same form (which should be a partial used by both the New and Edit views) to Edit the Kitten, #create and #update should do their jobs.
Make a delete link on the Kitten’s Show and Edit pages, as well as next to each Kitten listed in the Index page.
Implement a display of the flash hash which congratulates you on adding or editing or deleting kittens and makes fun of you for errors in your form.
Test out your Kitten creation machine to make sure all your controller actions are running properly.
Now it’s time to make the Kittens resource available via API.

Add the HTTParty gem to your project and open a Rails console. We’ll use the HTTParty gem to send requests to our app:

bundle add httparty
rails console
Then in the console:

response = HTTParty.get("http://localhost:3000/kittens")
Let’s see what we got back:

response.body #=> Should return a sloppy mess of HTML.
# alternatively, you can do this:
response.to_s
If you check out your server output, it’s probably processing as */* (i.e. all media types), e.g. Processing by KittensController#index as */*

Try asking specifically for a JSON response by adding the headers option:

json_response = HTTParty.get("http://localhost:3000/kittens", headers: { 'Accept' => 'application/json' })
You most likely will get a 406 Not Acceptable error - check your server console and you will see ActionController talking about UnknownFormat for your controller.

Now modify your KittenController’s #index method to #respond_to JSON and render the proper variables.
Test it out by making sure your HTTParty calls return the proper JSON strings, e.g.:

json_response = HTTParty.get("http://localhost:3000/kittens", headers: { 'Accept' => 'application/json' })
puts json_response.body
Do the same for your #show method, which will require you to provide an ID when making your request. Your CSRF protection will prevent you from creating, updating or deleting kittens via the API, so it’s not necessary to implement those.
Now you’ve got a website that is both a normal HTML-producing back end AND an API that can be used to pull data from it. You could use JavaScript calls from the front end to dynamically refresh your data now or even to load the whole page in the first place. Or maybe you’ll be hooking up a Kittens app to your iPhone and need a back end. It doesn’t matter, since now you’ve got a RESTful API.