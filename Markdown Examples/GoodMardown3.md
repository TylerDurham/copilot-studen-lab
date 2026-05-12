
# Lab 0: Lab Prerequisites  
**Estimated Time**
15 minutes  
**Objectives**
1. Login to the lab machine and the trial tenant
1. Sign up for a Dynamics 365 Sales Premium trial
1. Create a Developer Environment
1. Sign up for a Copilot Studio trial
1. Install a Dataverse solution
# Contents
This document is intended to walk you through prerequisites for Microsoft’s Copilot Studio workshop offerings.
## Login to the lab machine and explore the lab environment.
This is your virtual machine! You will be doing your labs here today to ensure you are the only user in this tenant. This guarantees the work you do will be your own and nobody can step on each other's toes.
1. On your screen, you should see a Windows login screen with the user name "Power". To log into this Windows account, we will use the **Resources** tab in this instruction panel. In the upper right corner of your screen, select your **Resources** tab and you will see a few passwords. To log into the Windows client, we will be using the password for the client.
2. Whenever you see *green text* in these instructions, you can click them and they will autofill whatever you have selected on the screen. Make sure the password field is selected, then click the green **Password** to copy it to VM login screen. Click the arrow at the right corner of the password box, and it will now log in to your virtual machine. You can click the **Instructions** tab to return to these instructions after.
![Resources and VM login](media/Lab00VirtualMachine.png)
**Note**: If you ever see an image in these instructions, you can click it and it will pop into another window where you can make it larger to view details.
# Change keyboard layout
**NOTE!** Only do this configuration if you do not want to use default US keyboard layout! Otherwise **skip to next task**.
1. Open keyboard layout selection in the system tray.
![Open language settings](media/Lab00Keyboard1.png)
2. Select the layout you want to use. If the layout is not listed, then you can add new keyboard layout by clicking **More keyboard settings**.
![Open language settings](media/Lab00Keyboard2.png)
3. Click **three dots** on the right of English (United States) and select **Language options**.
![Open language settings](media/Lab00Keyboard3.png)
4. Click **Add a keyboard** and select your preferred keyboard layout.
![Open language settings](media/Lab00Keyboard4.png)
# Add Dynamics 365 Trial subscription to an existing Microsoft 365 tenant.
This lab environment comes preconfigured with a Microsoft 365 tenant.  However since our workshop covers Dynamics 365 and Dataverse, we will need to add a Dynamics 365 trial to this exisiting tenant:
1. Open the Microsoft Edge browser at the bottom of the virtual machine on the taskbar. **Please ensure you are selecting the one inside the machine, not your own PC**.
 
 ![Open Power Automate portal](media/Lab00OpenEdge.png)
 
2. In Edge, click the link below to copy-paste it to browser address bar. You can also use *aka.ms/ppac* if you ever need to get to the Power Platform Admin Center.
   
   +++https://admin.powerplatform.com+++
 
3. Each virtual machine has its own set of login credentials you can find at the top of the **Resources** tab under *Administrative Username and Password* if you ever need them. When prompted, sign in using your lab administrative credentials.
**Do not use your personal account or your work account**.
   
    Username: "Administrative Username" from Resources tab
    Password: "Administrative Password" from Resources tab
 
4. Since you are on the only user in this machine, you can select **Don't show this again** and click **Yes** if prompted to ensure your account stays logged in and your password is saved in Edge. Another popup may prompt something similar; feel free to do it there as well.
 
 ![Stay signed in](media/Lab00StaySignedIn.png)
 
>
> **Note**: You may receive a message similar to "More information required".  If so, follow the prompts to set up multi-factor authentication. This may involve downloading the Authenticator app to your mobile device or providing a valid mobile phone number for authentication.
>
5. Open a new tab in Edge and navigate to https://dynamics.microsoft.com/en-us/dynamics-365-free-trial/, or click the link below to copy-paste it to the browser address bar.
 +++**https://dynamics.microsoft.com/en-us/dynamics-365-free-trial/**+++
 
6. Multiple Dynamics 365 options are provided, choose the solution appropriate for your workshop (Sales, Service…etc). If your workshop is not app specific, choose Dynamics 365 Sales. Ask your instructor if unsure. Choose “Try for free” on the appropriate solution.
7. Enter the Administrative Username email address from the Office 365 Credentials in the lab when asked “Enter your email to start your free trial” and choose “Start your free trial.”
![FreeTrial](media/Lab00FreeTrialAdminUsername.png)
8. Enter the Administrative Password from the Office 365 Credentials.
9. On the next screen, choose your Country/region and then enter a phone number.  The phone number does **not** need to be your own number and can be fictitious.  Choose Submit.
10. The trial will take a few minutes to be provisioned.  In your browser navigate to +++https://admin.powerplatform.microsoft.com/+++ and choose Environments.  In the list of environments, find one with Type of “Trial” and name similar to “Sales Trial” (depending on what trial you chose in previous step).  The state may show “Preparing”.  Use the Refresh button to monitor the state of the environment.  Once the State shows Ready, it is ready to use.
![FreeTrial](media/Lab00FreeTrialEnv.png)
# Add Power Apps developer environment
1. Navigate to +++https://aka.ms/PowerAppsDevPlan+++ in a new tab in your browser.
1. If prompted, sign in with the Administrative credentials.
1. Click on **Start free**. 
1. Enter the Administrative Username email address and choose "Start free"
>
>The environment that you have just created will be named **[FirstName LastName]'s Environment**. Dataverse will be added to the environment, but it may take up to five minutes. 
>
# Add Copilot Studio Trial
1. Navigate to +++https://copilotstudio.microsoft.com+++ in a new tab of your browser.
1. If prompted, sign in with the Administrative credentials.
1. In the Welcome to Microsoft Copilot Studio window, select **Start free trial**.
1. Choose Create to create a new Copilot.  Choose one of the templates, then click Create (no additional configuration needed right now).
# Import the lab solution
1. Click on the “Copilots” button on the left. You will see your new bot. Click the “Import Copilot” button. 
    ![A screenshot of a computer Description automatically generated](./media/L0/Lab00Image3.png)
1. Click **Go to Power Apps Solutions** and you will be navigated to +++https://make.powerapps.com/+++
1. Ensure the Developer environment created earlier is selected and click on **Solutions** in the left navigation 
1. Click on Import Solution in the menu and Browse. You can find the solution file in **C:\Labs\Content**, with file named **MyCustomCopilot_1_0_0_11.zip**.  If you don't see the solution file, check with your instructor. Select the solution file and click “Next” at the bottom 
    ![A screenshot of a computer Description automatically generated](./media/L0/Lab00Image4.png)
1. On the Re-establish connections screen, click Continue. 
    ![A screenshot of a computer Description automatically generated](./media/L0/Lab00Image5.png)
1. When the connection is established successfully, click import at the bottom.
>
>The import will take a few minutes to complete. When successfully imported, you will see a notification banner and the ‘MyCustomCopilot’ solution will appear in the list below.
>
Now for the Flow to work that is in the solution that will be used in a later lab, please click on the “Tables” button on the left-hand navigation of make.powerapps.com.
1. Click the “All” button and search “Project” at the top right. 
1. Open the Project table.
1. Under the "...columns and data" section, add three projects to the table. Such as:
|Project Name |Project Description |Project ID |Project Link |Start Date |
|-------|------|------|------|------|
|Project EASTERN BLUEBIRD |Project to track EASTERN BLUEBIRDs in the region |E1234568 |ProjectEB.com |6/3/2024 |
|Project GREAT BLUE HERON |Project to track GREAT BLUE HERONs in the region |E1234569 |ProjectGBH.com |6/1/2024 |
|Project SCISSOR-TAILED FLYCATCHER |Project to track SCISSOR-TAILED FLYCATCHERs in the region |E1234567 |ProjectSFC.com |6/1/2024 |
**Congratulations, you have now completed all the prerequisites!**
