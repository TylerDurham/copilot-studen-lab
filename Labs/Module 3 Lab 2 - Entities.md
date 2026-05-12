  # Module 3 Lab 2 - Entities
**Estimated Time**
15 minutes  
**Objectives**
1. Exercise 1: Create Custom Entities

Task 1: Create Entities. In this task you will learn how to create
custom entities.
Task 2: Test Entities.



1. Exercise 2: Topic Management

Task 1: Topic Management.

1. Copilot Generated Notes.

# Contents
In this lab, you will perform the actions necessary for building with
Copilot Studio and using custom Entities and Using Topic Management.

## Objectives

After completing this lab, you will be able to:

-   Create Custom Entities.

-   Understand how to use Topic Management.

## 

## Prerequisites

-   Ensure you are using the "incognito" or "InPrivate" browsing session
    of your modern browser. Additionally, use the latest version of
    Microsoft Edge for the best performance.

-   Use Office 365 credentials retrieved from Labs on Demand in Lab 1.

-   Always remember to replace M365xXXXXXX with your lab tenant prefix.

-   If you are experiencing any problems with working in your lab tenant
    -- please, notify your instructor as soon as possible.

## 

## Estimated Completion Time

30 minutes

# Exercise 1: Create Custom Entities  {#exercise-1-create-custom-entities .Title}

## Task 1: Create Entities. In this task you will learn how to create custom entities.

1.  Select **Settings** in your **MyCopilot Copilot**.

> ![A white background with black text Description automatically
> generated](Actions/media/image2.png)

2.  Select **Entities**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image3.png)
3.  Select **+ Add an entity** and Select **New entity**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image4.png)
4.  Select **Closed list**.

5.  Name the entity **Days of the week** and Add **Monday -- Friday**
    under Enter items by Selecting **Add**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image5.png)
6.  Select **+ Synonyms** next to each Day and add **Mon, Tues, Wed,
    Thur, Fri** for each day respectively. Use the **+ sign** to add the
    **Synonyms**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image6.png)>
> ![A screenshot of a computer Description automatically
> generated](Actions/media/image7.png)
7.  Select Save.

![A screenshot of a computer Description automatically
generated](Actions/media/image8.png)
8.  Select **Close**.

9.  Select **+ Add an entity** and Select **New entity**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image4.png)
10. Select **Regular expression**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image9.png)
11. Name the Regular Expression **Time** and use the pattern
    \^(\[01\]\\d\|2\[0-3\]):(\[0-5\]\\d)\\s\*-\\s\*(\[01\]\\d\|2\[0-3\]):(\[0-5\]\\d)\$
    in **Pattern**. Select **Save**.

[Copilot generated note](#regular-expression)
### Regular Expression Back

>
> ![A screenshot of a computer Description automatically
> generated](Actions/media/image10.png)
12. Select **Save**.

13. Select **Close**.

14. **Close** the Settings by Selecting the **X in the editor**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image11.png)
## Task 2: Test Entities.

1.  Select **Topics** and Select the **MyLearning Topic**.

2.  Under the classResponse is **equal to No condition** Select + and
    Select **Ask a question**.

3.  In the Question paste "Sorry you do not want to take a class. I am
    going to send you a free book, what delivery day works best for
    you?" Select **Days of the week** as the Identify by Selecting \>
    under Identify. Name the Variable **DeliveryDay**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image12.png)
4.  Select + below the Question added in step 3 and Select **Ask a
    Question**.

5.  In the question paste

> "What time works best for the delivery? For example:
>
> 09:00 - 10:30
>
> 13:45 - 15:00
>
> 08:15 - 09:45"
>
> Select **Time as the Identify** by Selecting \> under Identify. Name
> the Variable **responseTime**.
>
> ![A screenshot of a computer Description automatically
> generated](Actions/media/image13.png)
6.  Select + under the Question added in step 5 and Select **Send A
    Message**.

7.  Type "Great!. We will get the free material to you on: and select
    {X} and select the variables for **DeliveryDay** and
    **responseTime**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image14.png)
8.  Select **Reset** in the Test your copilot.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image15.png)
9.  At the '**Type your message'** prompt in the **Test copilot** pane,
    type Learning and follow the No path.

# Exercise 2: Topic Management  {#exercise-2-topic-management .Title}

## Task 1: Topic Management.

1.  Select **{X} Variables**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image16.png)
2.  Select **fullName**.

3.  Select **Global**(any topic can access).

> ![Screens screenshot of a computer screen Description automatically
> generated](Actions/media/image17.png)
4.  Select **Save**.

5.  Select + below the last Message you created and Select Topic
    management. Select **Go to another topic** and Select **Thank you**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image18.png)
6.  Select **Save**.

7.  Select **Topics** and Select **Thank you**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image19.png)
8.  Select in the Message and Select **{x}.**

9.  Select the **fullName variable**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image20.png)>
> ![A screenshot of a chat Description automatically
> generated](Actions/media/image21.png)
10. Select + and Select **Topic management**. Select **Go to another
    topic** and Select **Reset Conversation**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image22.png)
11. Select **Reset** in the Test your copilot.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image15.png)
12. At the '**Type your message'** prompt in the **Test copilot** pane,
    type Learning and follow the No path.

13. Select + under the Connector Action Send an email V2 and Select
    **Topic management**. Select **Go to another topic** and Select
    **Thank you**.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image23.png)
14. Select **Reset** in the Test your copilot.

> ![A screenshot of a computer Description automatically
> generated](Actions/media/image15.png)
15. At the '**Type your message'** prompt in the **Test copilot** pane,
    type Learning and follow the Yes path. [More Info.](#here)

# Copilot Generated Notes.
### Regular Expression
A regular expression, often abbreviated as \"regex,\" is a sequence of characters that defines a search
> pattern. This pattern is used to find matches within strings, helping
> you identify specific text or patterns of characters. Regular
> expressions are powerful tools for searching, replacing, and
> manipulating text.
>
> **From your document**: In your document, a regular expression is used
> to create custom entities. For example, a regular expression named
> \"Time\" uses the
> pattern \^(\[01\]\\\\d\|2\[0-3\]):(\[0-5\]\\\\d)\\\\s\*-\\\\s\*(\[01\]\\\\d\|2\[0-3\]):(\[0-5\]\\\\d)\$ to
> match time formats like \"09:00 - 10:30\" or \"13:45 - 15:00\"
>
> [back](#regular-expression-back)
