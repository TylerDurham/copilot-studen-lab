current_date_time=$(date +"%Y-%m-%d_%H-%M-%S")
pandoc.exe -f docx -t markdown '.\Module 1 Lab Setup - Copilot Studio Workshop.docx' -o 'Module 1 Lab Setup - Copilot Studio Workshop'$current_date_time.markdown --extract-media=LabSetup
pandoc.exe -f docx -t markdown '.\Module 2 Labs - Build with Generative AI in Copilot Studio.docx' -o 'Module 2 Labs - Build with Generative AI in Copilot Studio'$current_date_time.markdown --extract-media=BuildWithAI
pandoc.exe -f docx -t markdown '.\Module 3 Lab 1 - Build a Topic and Calling Actions.docx' -o 'Module 3 Lab 1 - Build a Topic and Calling Actions'$current_date_time.markdown --extract-media=Entities
pandoc.exe -f docx -t markdown '.\Module 3 Lab 2 - Entities.docx' -o 'Module 3 Lab 2 - Entities'$current_date_time.markdown --extract-media=Actions
pandoc.exe -f docx -t markdown '.\Module 4 Labs - Surface your Copilot in Teams.docx' -o 'Module 4 Labs - Surface your Copilot in Teams.docx'$current_date_time.markdown --extract-media=Teams
