\# API Interaction Summary



\*\*Name:\*\* Nazmul Hussain  

\*\*Roll Number:\*\* 2601060197  

\*\*Course:\*\* BCA AI \& Data Science  

\*\*University:\*\* K.R. Mangalam University



\## 1. GitHub REST API



\*\*Endpoint:\*\* https://api.github.com/users/nazmulhussain-glitch



\*\*HTTP Method:\*\* GET



This API retrieves public information about a GitHub user.



\### Retrieved Information

\- Username: nazmulhussain-glitch

\- Public Repositories: 6

\- Followers: 0



\### Command Used

```bash

curl -s https://api.github.com/users/nazmulhussain-glitch | jq '.' > API/github\_profile.json

```



\## 2. JSONPlaceholder API



\*\*Endpoint:\*\* https://jsonplaceholder.typicode.com/posts?\_limit=10



\*\*HTTP Method:\*\* GET



This API provides sample post data for testing and learning API interactions.



\### Retrieved Information

\- Total Posts Retrieved: 10

\- Data Format: JSON

\- Each post contains userId, id, title, and body.



\### Command Used

```bash

curl -s 'https://jsonplaceholder.typicode.com/posts?\_limit=10' | jq '.' > API/sample\_posts.json

```



\## 3. Tools Used



\- \*\*curl:\*\* Used to send HTTP GET requests and retrieve API data.

\- \*\*jq:\*\* Used to format and process JSON responses.

\- \*\*GitHub REST API:\*\* Used to retrieve GitHub profile information.

\- \*\*JSONPlaceholder:\*\* Used to retrieve sample post data.



\## 4. Conclusion



Successfully accessed two public APIs using curl and processed their JSON responses using jq. The retrieved information was saved in separate JSON files for documentation and further analysis.

