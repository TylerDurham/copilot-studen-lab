# Lab 0: Lab Prerequisites

## Estimated Time

20 minutes

## Objectives

In these prerequisites, we will be making sure our environment is set up with Dataverse so we can build a table, apps, a flow, and a solution to hold everything together for easy export. 
We will then provision an approval via Power Automate. Approvals take some time to set up in your environment, so we want to make sure they are ready to go when you get to that lab. 

# Log into lab virtual machine

This is your virtual machine! You will be doing your labs here today to ensure you are the only user in this tenant. This guarantees the work you do will be your own and nobody can step on each other's toes.

1. On your screen, you should see a Windows login screen with the user name "Power". To log into this Windows account, we will use the **Resources** tab in this instruction panel. In the upper right corner of your screen, 
select your **Resources** tab and you will see a few passwords. To log into the Windows client, we will be using the password for the client.

2. Whenever you see *green text* in these instructions, you can click them and they will autofill whatever you have selected on the screen. Make sure the password field is selected, 
then click the green **Password** to copy it to VM login screen. Click the arrow at the right corner of the password box, and it will now log in to your virtual machine. You can click the **Instructions** tab to return to these instructions after.
   
   ![Resources and VM login](media/Lab00VirtualMachine.png)
    <br>

    **Note**: If you ever see an image in these instructions, you can click it and it will pop into another window where you can make it larger to view details.

# Change keyboard layout

**NOTE!** Only do this configuration if you do not want to use default US keyboard layout! Otherwise **skip to next task**.

1. Open keyboard layout selection in the system tray.
   
   ![Open language settings](media/Lab00Keyboard1.png)
    <br>

2. Select the layout you want to use. If the layout is not listed, then you can add new keyboard layout by clicking **More keyboard settings**.
   
   ![Open language settings](media/Lab00Keyboard2.png)
    <br>

3. Click **three dots** on the right of English (United States) and select **Language options**.
   
    ![Open language settings](media/Lab00Keyboard3.png)
    <br>

4. Click **Add a keyboard** and select your preferred keyboard layout.

    ![Open language settings](media/Lab00Keyboard4.png)
    <br>

# Add Dataverse to your environment

In this section, we will be adding Dataverse to our environment. Dataverse is the data source we will be working with for these labs.

1. Open the Microsoft Edge browser at the bottom of the virtual machine on the taskbar. **Please ensure you are selecting the one inside the machine, not your own PC**.
   
    ![Open Power Automate portal](media/Lab00OpenEdge.png)
    <br>

2. To add Dataverse, you need to visit the Power Platform Admin Center. In Edge, click the link below to copy-paste it to browser address bar. You can also use *aka.ms/ppac* if you ever need to get to the Power Platform Admin Center.
   
   +++**https://admin.powerplatform.com**+++
    <br>

3. Each virtual machine has its own set of login credentials you can find at the top of the **Resources** tab under *Administrative Username and Password* if you ever need them. When prompted, sign in using your lab administrative credentials.
**Do not use your personal account or your work account**.
   
    Username: +++**@lab.CloudCredential(SSGM3653sharpStakeholderJudDoran).AdministrativeUsername**+++


    Password: +++**@lab.CloudCredential(SSGM3653sharpStakeholderJudDoran).AdministrativePassword**+++
    <br>

4. You will be prompted that you need additional information to verify this account. Click the **Next** button.

    ![Additional Info](media/Lab00AdditionalInfo.png)
    <br>

5. If you have the Microsoft Authenticator app, you can use it for the next step, or you can click **I want to set up a different method** in the bottom left corner.

    ![Authenticator step 1](media/Lab00Authenticator1.png)
    <br>

6. If you don’t want to use the Authenticator app, pick **Phone** for your method and click **Confirm**. Enter your phone number and click **Next**.

    ![Authenticator step 2](media/Lab00Authenticator2.png)
    <br>

7. You will receive a text message from the Microsoft Authentication number with a 6-digit code. Enter the code and click Next. Your account will now prompt you with this code when you sign in with these admin credentials.

8. Once verified, click the Next button then Done.

9. Since you are on the only user in this machine, you can select **Don't show this again** and click **Yes** if prompted to ensure your account stays logged in and your password is saved in Edge. Another popup may prompt something similar; feel free to do it there as well.
   
    ![Stay signed in](media/Lab00StaySignedIn.png)
    <br>

10. The Power Platform Admin Center should now be open. Close the “Get Started” dialogue when you first log in, then select Environments from the left menu. You should see one environment called **Contoso (default)**.
   
    ![New environment](media/Lab00NewEnvironment1.png)
    <br>

11.	At the top of the screen, select **+ New** to create a new environment.

    ![New environment settings](media/Lab00NewEnvironment2A.png)
    <br>

12. In the pane that opens on the right side of the screen, name your new environment **DV_Your Initials**. If your name is John Doe, your environment would be **DV_JD**, for example. Select **Developer** for Type, and click **Next**.

    ![](media/Lab00NewEnvironment3A.png)
    <br>

13.	A popout should appear on the right side of the screen. Click **Save** in the bottom right corner of that popout to add this environment to your tenant. You should now see it in your list of environments.

    ![](media/Lab00NewEnvironment4A.png)
    <br>

# Provision Power Automate Approval feature

The last lab in this workshop will require the out-of-the-box approvals functionality to work. Approvals are stored in Dataverse and require some time to setup. In this section, we will be kicking off an approval flow to start this process.

1. In your Edge browser, visit +++**https://make.powerautomate.com**+++.

    ![Open Power Automate portal](media/Lab00PowerAutomateSite.png)
    <br>

2. In the upper left corner of the screen, you will see **Environments**. Select the environment you just created (DV_Your Initials).

    ![](media/Lab00SelectDevEnvironment.png)
    <br>

3. Click **My Flows** on the left side of the screen.
    <br>

4. To create a new flow, select **+ New flow** \> **Instant cloud flow**

    ![Create instant cloud flow](media/Lab00NewFlow.png)
    <br>

5. We will be kicking off this flow with a button press, so select **Manually trigger a flow** as a trigger, enter +++**Provision Approval feature**+++ as the name of the flow and click **Create**.

    ![Select manual trigger and define name of the flow](media/Lab00ManualTrigger.png)
    <br>

6. Click on the **plus button** under the trigger, then click **Add an action**.

    ![Add new step](media/Lab00NewFlowStep.png)
    <br>

7. In the pane that opens on the left side of the screen, search for "Create an approval" and select the **Create an approval** action.

    ![Add Create an approval action](media/Lab00AddApprovalAction.png)
    <br>

8. You will be prompted to create a connection since it's your first time using Approvals in this environment. Click **Create New**.
    <br>

9. For Approval Type, select **Approve/Reject – first to respond**.
    
     ![Select approve reject first to respond](media/Lab00ApproveReject.png)
     <br>

10. Set the following action values:
    
    - Title: +++**Provisioning approval feature**+++
    - Assigned To: +++**@lab.CloudCredential(SSGM3653sharpStakeholderJudDoran).AdministrativeUsername**+++
    
    <br>

    ![Set action title and assigned to](media/Lab00ApprovalActionValues.png)

    <br>

11. Click **Save** in the upper right corner of the screen.

    ![Save flow](media/Lab00ApprovalSave.png)
    <br>

12. You will see the flowing warning on the banner regarding Microsoft Dataverse database not provisioned yet, which is required for approvals to work. This makes sense as we haven't provisioned approvals in this environment yet. 
It is also stated that by running the flow will provision all the required components for approvals to work, so you can **ignore** this warning.

    ![Ignore Dataverse warning](media/Lab00IgnoreApprovalWarning.png)
    <br>

13. To kick off your flow, click **Test** in the upper right corner of the screen.

    ![Test flow](media/Lab00ApprovalTest.png)
    <br>

14. Select **Manually** and click **Test**.

    ![Select manually](media/Lab00StartFlow.png)
    <br>

15. Click **Continue**.

    ![Click Continue](media/Lab00ContinueApproval.png)
    <br>

16. Click **Run flow**.

    ![Run flow](media/Lab00RunFlow.png)
    <br>

17. This flow run will take about 5-10 minutes to run initially as it will provision the Power Automate approval solutions to the environment. So long as it doesn't fail immediately, you are good to go.

    **NOTE!** You do **not need to wait** until the flow run is finished.
    <br>

# Congratulations

In this lab, we created a new environment for Dataverse and provisioned approvals in that environment. If you have any questions on what you did or why you did it, please reach out to your instructor.