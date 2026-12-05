CORNER SLICE - UPDATED STUDENT PIZZA ORDERING WEB APPLICATION

ASP.NET Web Forms / C# / .NET Framework 4.7.2. Open the solution in Visual Studio 2022.

Updates in this version:
- Quantity starts at 1 and is limited to 1-10, with server-side validation.
- Removed the extra ZAR explanation from the page.
- Page uses UTF-8 encoding for normal display of punctuation and accented characters.
- After placing an order, the order form is replaced by an order summary.
- The summary displays an estimated delivery or collection time.
- A 10-minute edit/cancel window is shown on the confirmation screen.

This remains a demonstration project. Orders are held in the current web session only; they are not stored in a database and no real restaurant notification or payment is made. The 10-minute window is a demo rule, not a real dispatch system.

Open 38948087_Magagula.sln, restore NuGet packages if prompted, set the web project as startup project, and run WebForm1.aspx.
