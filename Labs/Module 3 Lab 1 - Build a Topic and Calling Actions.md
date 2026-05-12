# Module 3 Lab 1 - Build a Topic and Calling Actions

**Estimated Time**
15 minutes  

**Objectives**
1. Exercise 1: Create a Topic from Description with Copilot<br>
Task 1: Create a Topic. In this task you will learn how to create a
Topic in CoPilot Studio.<br>
Task 2: Build Topic. In this task you will continue to build your
topic.
1. Exercise 2: Create and use an Action.<br>
Task 1: Build your topic and use an Action. In this task you will use a
Power Automate Action in your topic.<br>
Task 2: Create an Action.<br>
Task 3: Test your Action.<br>
1. Exercise 3: Create an Action.<br>
Task 1: Create an Action. In this task you will learn to create an
Action and continue to build your topic.<br>
1. Exercise 4: Call an Action: Connector<br>
Task 1: Use a Connector. In this task you will learn to create a
connector and continue to build your topic.<br>

# Contents
This document is intended to walk you through Building a Topic and calling Actions in Copilot Studio.

# Exercise 1: Create a Topic from Description with Copilot 

**Objectives:**

-   Create a topic.

## Task 1: Create a Topic. In this task you will learn how to create a Topic in CoPilot Studio.

1.  Select **Overview** on your **MyCopilot** **Copilot** you created in
    Lab 1.

![A screenshot of a computer Description automatically
generated](Entities/media/image2.png)
2.  Disable "**Allow the AI to use its own general knowledge**" and
    select **Continue**.

![A screenshot of a computer Description automatically
generated](Entities/media/image3.png)
![A screenshot of a computer Description automatically
generated](Entities/media/image4.png)
3.  Select **Topics** and **System**. Disable the **Conversation
    boosting** Topic.

![A screenshot of a computer Description automatically
generated](Entities/media/image5.png)
4.  Select **+Add a topic** and Select **Create from description with
    Copilot**.

![A screenshot of a computer Description automatically
generated](Entities/media/image6.png)
5.  Name your topic "**MyLearning**" and **Create a topic to use "Let a
    user scheduled a class from a learning path**".

![A screenshot of a computer Description automatically
generated](Entities/media/image7.png)
6.  Delete everything under the trigger was created by clicking the
    nodes ... and Selecting Delete until your Copilot looks like the
    following image. The Phrases may differ. Select **Save**.

![A screenshot of a computer Description automatically
generated](Entities/media/image8.png)
![A screenshot of a computer Description automatically
generated](Entities/media/image9.png)
## Task 2: Build Topic. In this task you will continue to build your topic.

1.  Select add node by Selecting + and Select **Ask with adaptive
    card**.

![A screenshot of a computer Description automatically
generated](Entities/media/image10.png)
2.  **Select in the middle of the Adaptive Card. Add the following json
    in the json editor.**

{
  "type": "AdaptiveCard",
  "body": [
    {
      "type": "TextBlock",
      "text": "Select the training class you want to attend:",
      "wrap": true,
      "size": "Medium",
      "weight": "Bolder"
    },
    {
      "type": "Input.ChoiceSet",
      "id": "selectedClass",
      "style": "expanded",
      "choices": [
        {
          "title": "Intro to Machine Learning",
          "value": "Intro to Machine Learning"
        },
        {
          "title": "AI For Starters",
          "value": "AI For Starters"
        },
        {
          "title": "Computer Vision",
          "value": "Computer Vision"
        }
      ]
    }
  ],
  "actions": [
    {
      "type": "Action.Submit",
      "title": "Submit",
      "data": {
        "outputType": "classSelection",
        "output": "${selectedClass}"
      }
    }
  ],
  "$schema": "http://adaptivecards.io/schemas/adaptive-card.json",
  "version": "1.3"
}


\*Note -- You may see an error that should go away when adding the
adaptive card.

3.  Select **Save.**

![A screenshot of a computer Description automatically
generated](Entities/media/image11.png)
Notice the Outputs.

> ![](Entities/media/image12.png)
4.  Select + and **Advanced** and Select **Generative answers**.

![A screenshot of a computer Description automatically
generated](Entities/media/image13.png)
5.  On the Input Select the \> and select selectedClass.

![A screenshot of a computer Description automatically
generated](Entities/media/image14.png)
6.  Select **Edit** on Data Sources.

![](Entities/media/image15.png)
7.  Select **Search only selected sources** select the txt documents.
    Add "**Summarize the selected class and make sure you supply the
    professor**" in the customizable prompt. Select **Save**.

![Screens screenshot of a computer Description automatically
generated](Entities/media/image16.png)
8.  Select **Reset** in the Test your copilot.

> ![A screenshot of a computer Description automatically
> generated](Entities/media/image17.png)
9.  At the '**Type your message'** prompt in the **Test copilot** pane,
    type "Learning".

> Test each of the selections on the Adaptive card and Select Submit.
> Reset the Test your copilot each time. Verify that the information
> provided is accurate.
>
> ![A screenshot of a computer Description automatically
> generated](Entities/media/image18.png)
## 

# Exercise 2: Create and use an Action. 

**Objectives:**

-   Continue to build your Topic.

-   Create an Action.

-   Use an Action.

## Task 1: Build your topic and use an Action. In this task you will use a Power Automate Action in your topic.

1.  In your Copilot click on + and Select **Ask a question**.

![A screenshot of a computer Description automatically
generated](Entities/media/image19.png)
2.  Enter a message that says "Would you like to sign up for this
    class?" and Add two options that are **Yes** and **No** by Selecting
    the + **New option**.

![A screenshot of a computer screen Description automatically
generated](Entities/media/image20.png)
3.  Select **Var1** and change the variable name to **classResponse**
    and Select **Save**.

![A screenshot of a computer Description automatically
generated](Entities/media/image21.png)
4.  Your Copilot should look like this:

![A screenshot of a computer Description automatically
generated](Entities/media/image22.png)
![A screenshot of a computer Description automatically
generated](Entities/media/image23.png)
![A screenshot of a computer Description automatically
generated](Entities/media/image24.png)
Under the **ClassResponse is equal to yes** condition Select + and
Select Ask **A Question.**

Add "What is your Full Name?" for the message. Change Identify to Person
name by selecting the \> button under identify. Change the variable name
to fullName by selecting on Var1 under Save user response as.

![A screenshot of a computer Description automatically
generated](Entities/media/image25.png)
![A screenshot of a computer Description automatically
generated](Entities/media/image26.png)
5.  Under the Question you added in step 4 Select + and Select Ask A
    Question.

Add "What is your email?" for the message. Change Identify to Email by
selecting the \> button under identify. Change the variable name to
emailAddress by selecting the Var1 under Save user response as.

![A screenshot of a computer Description automatically
generated](Entities/media/image27.png)
## Task 2: Create an Action. 

6.  Select + under the question you added in step 7. Select **Call an
    action** and **Select Create a flow**.

![A screenshot of a computer Description automatically
generated](Entities/media/image28.png)
7.  In the new tab that opened Select **Run a flow from a Copilot** and
    rename the flow to "**Save Class Registration**" and then Select
    **Run a flow from Copilot**.

![A screenshot of a computer Description automatically
generated](Entities/media/image29.png)
8.  Select **Add an input** and select **Text**. Repeat 3 more times so
    you have 4 text inputs.

![A screenshot of a computer Description automatically
generated](Entities/media/image30.png)
9.  Change each input to FullName, EmailAddress, Class, Date.

![A screenshot of a computer Description automatically
generated](Entities/media/image31.png)
10. Select the + under Run flow from Copilot and Select **Add an
    Action**.

![A screenshot of a computer Description automatically
generated](Entities/media/image32.png)
11. Search for **Dataverse**. Select **See more** and Select **Add a new
    row**.

![A screenshot of a computer Description automatically
generated](Entities/media/image33.png)
![A screenshot of a computer Description automatically
generated](Entities/media/image34.png)
12. Select **Sign in.**

![](Entities/media/image35.png)
13. Sign in with your lab Administrative Username and Administrative
    Password.

14. Choose the **table ClassParticipants**.

15. Select the **Lightning bolt** and Select the **Dynamic Content**
    Email Address and FullName.

![A screenshot of a computer Description automatically
generated](Entities/media/image36.png)
16. Select Advanced parameters and Select **Class** and **Date**.

![A screenshot of a computer Description automatically
generated](Entities/media/image37.png)
17. Select the **Lightning bolt** and Select the **Dynamic Content** for
    Class and Date.

![](Entities/media/image38.png)
18. Select + and Select **compose**.

19. In the Compose add the following HTML. To get the email address
    Select the **lighting bolt** and select **Participant Name** and
    Class from the **Add new row action**.

20. \<p\>Thank you \[participant Name\] for signing up for class
    \<strong\> \[className\] \</strong\>\</p\>

![A screenshot of a computer Description automatically
generated](Entities/media/image39.png)
21. Select **Respond to Copilot**. Select **Output** and Select
    **Text**.

22. Name the Output **HTML** and Select the Dynamic output of the
    Compose action.

![A screenshot of a computer Description automatically
generated](Entities/media/image40.png)
23. Select **Save**.

![A screenshot of a computer Description automatically
generated](Entities/media/image41.png)
24. Navigate back to your Copilot which should still be an open tab in
    your browser session. Select **Done**.

![A screenshot of a computer Description automatically
generated](Entities/media/image42.png)
25. Select **Call an action** and Select the flow "**Save Class
    Registration**"

> ![A screenshot of a computer Description automatically
> generated](Entities/media/image43.png)
26. Select the \> next to FullName, EmailAddress, and Class, and select
    FullName, EmailAddress, and selectClass to match the inputs.

![A screenshot of a computer Description automatically
generated](Entities/media/image44.png)
27. Select the \> below the Date input and Select Forumla. In the
    Formula type **Text(DateAdd(Today(), 7))** and select **Insert**.

![A screenshot of a computer Description automatically
generated](Entities/media/image45.png)
28. Select **Save** to save your copilot.

## Task 4: Test your Action. 

29. Select **Reset** in the Test your copilot.

> ![A screenshot of a computer Description automatically
> generated](Entities/media/image17.png)
30. At the '**Type your message'** prompt in the **Test copilot** pane,
    type "Learning".

31. Follow the Copilot by answering yes and supplying your name and
    email address.

32. In a new browser tab navigate to **make.powerapps.com** and select
    Tables -\> Custom -\> ClassParticipants.

> ![A screenshot of a computer Description automatically
> generated](Entities/media/image46.png)>
> ![](Entities/media/image47.png)
# Exercise 3: Create an Action. 

##  

**Objectives:**

-   Create an Action.

-   Use an Action.

## Task 1: Create an Action. In this task you will learn to create an Action and continue to build your topic.

1.  Select **Actions** and Select + **Add an action**.

![A screenshot of a computer Description automatically
generated](Entities/media/image48.png)
2.  Search for **Dataverse** and Select **List rows from selected
    environment**.

![A screenshot of a computer Description automatically
generated](Entities/media/image49.png)
3.  Select **Next**.

![A screenshot of a computer Description automatically
generated](Entities/media/image50.png)
4.  Select **Next**.

5.  Select **Finish**.

6.  Select the **Microsoft Dataverse** action that was just created.

![A screenshot of a computer Description automatically
generated](Entities/media/image51.png)
7.  Under Details Select '**Ask the user before running this action.**'

8.  Create a message to display that says, "**Would you like to see
    everyone else signed up for classes?**

![A screenshot of a computer Description automatically
generated](Entities/media/image52.png)
9.  Select **Inputs**.

![A screenshot of a computer Description automatically
generated](Entities/media/image53.png)
10. Select **Dynamically fill with best option**. And change the option
    to **Set as a value**.

![A screenshot of a computer Description automatically
generated](Entities/media/image54.png)
11. Select **Confirm**.

12. Select in **Value** and Select the correct environment.

![A screenshot of a computer Description automatically
generated](Entities/media/image55.png)
13. Select **Dynamically fill with best option** and change the option
    to **Set as a value**.

14. Select **Confirm**.

15. Select in **Value** and Select the **ClassParticipants**.

![A screenshot of a computer Description automatically
generated](Entities/media/image56.png)
16. Select **Outputs** and Select **Respond to the user after running
    this action.**

![A screenshot of a computer Description automatically
generated](Entities/media/image57.png)
17. Add OutputOne for the Display Name and Description the for the
    Response output.

![A screenshot of a computer screen Description automatically
generated](Entities/media/image58.png)
18. Select Add and Select Value Table; and add a second output Named
    **OutputTwo** with the description **OutputTwo**.

![](Entities/media/image59.png)
![A screenshot of a computer Description automatically
generated](Entities/media/image60.png)
19. Select **Save**.

20. Select Topics and Select the MyLearning topic.

![A screenshot of a computer Description automatically
generated](Entities/media/image61.png)
21. Select + below the Power Automate action. Select **Call an action**,
    select the **Plugin**, and select the **List rows from selected
    environment action**.

![A screenshot of a computer Description automatically
generated](Entities/media/image62.png)
22. Select **Save** to save your copilot.

23. Select **Reset** in the Test your copilot.

> ![A screenshot of a computer Description automatically
> generated](Entities/media/image17.png)
24. At the '**Type your message'** prompt in the **Test copilot** pane,
    type "Learning".

25. Follow the Copilot by answering **yes** and supplying your name and
    email address.

26. Select **Connect**.

![A screenshot of a chat Description automatically
generated](Entities/media/image63.png)
27. Select **Connect**.

![A screenshot of a chat Description automatically
generated](Entities/media/image64.png)
28. Select **Submit**.

![A screenshot of a computer Description automatically
generated](Entities/media/image65.png)
29. Select **Save** to save your copilot.

30. Select **Reset** in the Test your copilot.

> ![A screenshot of a computer Description automatically
> generated](Entities/media/image17.png)
31. At the '**Type your message'** prompt in the **Test copilot** pane,
    type "Learning".

32. Follow the Copilot by answering **yes** and supplying your name and
    email address.

# Exercise 3: Call an Action: Connector 

**Objectives:**

-   Use a Connector Action.

## Task 1: Use a Connector. In this task you will learn to create a connector and continue to build your topic. 

1.  Click + under the Plugin action that was created in the previous
    section and Select **Call an action**. Click on **Connector** and
    search for and **Select send an email v2** that is **Office 365
    Outlook**.

![A screenshot of a computer Description automatically
generated](Entities/media/image66.png)
2.  In the Inputs select **emailAddress** for the To (String),
    **selectedClass** for the Subject(String), **HTML** for the
    Body(String).

![A screenshot of a computer Description automatically
generated](Entities/media/image67.png)
3.  Select **Save** to save your copilot.

4.  Select **Reset** in the Test your copilot.

> ![A screenshot of a computer Description automatically
> generated](Entities/media/image17.png)
5.  At the '**Type your message'** prompt in the **Test copilot** pane,
    type "Learning".

6.  Follow the Copilot by answering **yes** and supplying your name and
    email address.

7.  Select **Connect**.

8.  Select **Connect**.

> ![A screenshot of a computer Description automatically
> generated](Entities/media/image68.png)
9.  Select **Reset** in the Test your copilot.

> ![A screenshot of a computer Description automatically
> generated](Entities/media/image17.png)
10. At the '**Type your message'** prompt in the **Test copilot** pane,
    type "Learning".

11. Follow the Copilot by answering yes and supplying your name and
    email address.

> For you email address make sure you use the account for the LOD
> environment.

![A screenshot of a computer Description automatically
generated](Entities/media/image69.png)
12. Once the Copilot finishes Select the **App Launcher** and Select
    **Outlook**.

> ![A screenshot of a computer Description automatically
> generated](Entities/media/image70.png)>
> ![A screenshot of a chat Description automatically
> generated](Entities/media/image71.png)