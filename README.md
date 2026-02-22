SAP Document Reporting and Compliance – Project Planning, Implementation, Application

This repository contains ABAP code examples for the SAPPRESS book SAP Document Reporting and Compliance – Project Planning, Implementation, Application. The code is managed with abapGit. The examples demonstrate the implementation of BAdIs and function modules in the context of SAP Document and Reporting Compliance (DRC).

## Contents

- **BAdI implementation for HU**
Contains the class [`ZCL_EDOC_ADAPTOR_HU_ADD_MAIL`](src/zcl_edoc_adaptor_hu_add_mail.clas. abap) and the associated BAdI implementation [`ZEI_EDOC_ADAPTOR_HU_ADDMAIL`](src/zei_edoc_adaptor_hu_addmail.enho.xml).

- **Function module for error notification**
The function module [`ZEDOC_HU_ERROR_NOTIFICATION`](src/z_edoc.fugr.zedoc_hu_error_notification.abap) sends notifications by e-mail in the event of errors in the eDocument process.

## Import into your own SAP system with abapGit

1. **Install abapGit**  
   Download the abapGit report from [https://abapgit.org](https://abapgit.org) and install it in your SAP system.

2. **Add repository as online repo**  
   - Open the abapGit program in the SAP GUI (`SE38 > ZABAPGIT_STANDALONE`).
   - Select “New Online Repository.”
   - Enter the URL of this Git repository.

3. **Synchronize repository**  
   - Select the repository in abapGit.
   - Click “Pull” to import the objects into your SAP system.

4. **Activate**  
   - After