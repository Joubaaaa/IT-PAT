//CHRIS JOUBERT GRADE 12 IT PAT 2024
unit Main_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Imaging.pngimage, Vcl.Imaging.jpeg, Vcl.Buttons, Data.DB,
  Vcl.Grids, dmDuffinAuctioning_U, Vcl.DBGrids, Vcl.Samples.Spin, Register_u, math, Report_u,
  Vcl.Mask, ClassDefinition;

type
  TfrmMain = class(TForm)
    PageControl: TPageControl;
    tbshtLogin: TTabSheet;
    tbshtClients: TTabSheet;
    tbshtCalender: TTabSheet;
    tbshtAdmHouses: TTabSheet;
    pnlHome: TPanel;
    lblHeading: TLabel;
    imglogo: TImage;
    lblUsername: TLabel;
    lblPassword: TLabel;
    lblmessage: TLabel;
    edtUsername: TEdit;
    edtPassword: TEdit;
    cbxShow: TCheckBox;
    imgcopyright: TImage;
    bbtnclose: TBitBtn;
    pnlcalender: TPanel;
    lblslamount: TLabel;
    lblcaref: TLabel;
    lblcadate: TLabel;
    dbgCalender: TDBGrid;
    edtslamount: TEdit;
    dtpcadate: TDateTimePicker;
    pnlClients: TPanel;
    lblclname: TLabel;
    lblclsurname: TLabel;
    lblclphone: TLabel;
    lblclemail: TLabel;
    lblclients: TLabel;
    dbgClients: TDBGrid;
    edtclname: TEdit;
    edtclsurname: TEdit;
    edtclphone: TEdit;
    edtclemail: TEdit;
    pnlhouses: TPanel;
    lblhorealtor: TLabel;
    lblhostartprice: TLabel;
    lbladmhouses: TLabel;
    dbgHouses: TDBGrid;
    edthorealtor: TEdit;
    speclpurchased: TSpinEdit;
    lblclpurchased: TLabel;
    pnlcover: TPanel;
    pnltocalender: TPanel;
    pnltohouses: TPanel;
    pnltoclients: TPanel;
    pnllogin: TPanel;
    pnllogout: TPanel;
    pnlregister: TPanel;
    pnlclcontrol: TPanel;
    pnlclfirst: TPanel;
    pnlclprior: TPanel;
    pnlclnext: TPanel;
    pnlcllast: TPanel;
    pnlcldelete: TPanel;
    pnlclinsert: TPanel;
    pnlclupdate: TPanel;
    pnlhocontrol: TPanel;
    pnlhofirst: TPanel;
    pnlhoprior: TPanel;
    pnlhonext: TPanel;
    pnlholast: TPanel;
    pnlhodelete: TPanel;
    pnlhoinsert: TPanel;
    pnlhoupdate: TPanel;
    pnlcacontrol: TPanel;
    pnlcafirst: TPanel;
    pnlcaprior: TPanel;
    pnlcanext: TPanel;
    pnlcalast: TPanel;
    tbshtClHouses: TTabSheet;
    pnlclhouses: TPanel;
    lblfilter: TLabel;
    lblclhouses: TLabel;
    dbgclhouses: TDBGrid;
    pnlcontrol: TPanel;
    pnlhoclfirst: TPanel;
    pnlhoclprior: TPanel;
    pnlhoclnext: TPanel;
    pnlhocllast: TPanel;
    lblhoauction: TLabel;
    edthoaddress: TEdit;
    lblhoaddress: TLabel;
    lblhocity: TLabel;
    lblhobathrooms: TLabel;
    dtphoauction: TDateTimePicker;
    edthostartprice: TEdit;
    lblhostartdate: TLabel;
    lblhoenddate: TLabel;
    dtphostart: TDateTimePicker;
    dtphoend: TDateTimePicker;
    edthocity: TEdit;
    lblhobedrooms: TLabel;
    lblhoprev: TLabel;
    lblhosolar: TLabel;
    radhoyes: TRadioButton;
    radhono: TRadioButton;
    spehobedrooms: TSpinEdit;
    spehobathrooms: TSpinEdit;
    spehoprev: TSpinEdit;
    pnlcontact: TPanel;
    pnlclear: TPanel;
    lblsolar: TLabel;
    cbxsolar: TCheckBox;
    pnlhoapply: TPanel;
    edtmin: TEdit;
    lblbetween: TLabel;
    lbland: TLabel;
    edtmax: TEdit;
    lblcity: TLabel;
    cmbcity: TComboBox;
    pnlavgcity: TPanel;
    pnlminbed: TPanel;
    lblnew: TLabel;
    pnlcadone: TPanel;
    pnlcadelete: TPanel;
    pnlcasearch: TPanel;
    pnlcacover: TPanel;
    lblcalender: TLabel;
    pnlcaclient: TPanel;
    pnlcareport: TPanel;
    pnlcahouse: TPanel;
    pnlcaclear: TPanel;
    cmbcaref: TComboBox;
    lblcastart: TLabel;
    lblcaend: TLabel;
    lblcaauc: TLabel;
    pnlcaauc: TPanel;
    procedure ClientConnection(Sender: TObject);
    procedure pnlRegisterClick(Sender: TObject);
    procedure cbxShowClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure pnlLogOutClick(Sender: TObject);
    procedure pnlLogInClick(Sender: TObject);
    procedure pnlToCalenderClick(Sender: TObject);
    procedure pnlToClientsClick(Sender: TObject);
    procedure pnlToHousesClick(Sender: TObject);
    procedure pnlclfirstClick(Sender: TObject);
    procedure pnlclpriorClick(Sender: TObject);
    procedure pnlclnextClick(Sender: TObject);
    procedure pnlcllastClick(Sender: TObject);
    procedure dbgClientsCellClick(Column: TColumn);
    procedure pnlcldeleteClick(Sender: TObject);
    procedure pnlclinsertClick(Sender: TObject);
    procedure pnlclupdateClick(Sender: TObject);
    procedure dbgClientsDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dbgClientsMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure dbgClientsMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure pnlhofirstClick(Sender: TObject);
    procedure pnlhopriorClick(Sender: TObject);
    procedure pnlhonextClick(Sender: TObject);
    procedure pnlholastClick(Sender: TObject);
    procedure pnlhodeleteClick(Sender: TObject);
    procedure pnlhoinsertClick(Sender: TObject);
    procedure dbgHousesDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dbgHousesMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure dbgHousesMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure dbgHousesCellClick(Column: TColumn);
    procedure pnlcontactClick(Sender: TObject);
    procedure pnlhoupdateClick(Sender: TObject);
    procedure pnlclearClick(Sender: TObject);
    procedure dbgclhousesDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure pnlhoclfirstClick(Sender: TObject);
    procedure pnlhoclpriorClick(Sender: TObject);
    procedure pnlhoclnextClick(Sender: TObject);
    procedure pnlhocllastClick(Sender: TObject);
    procedure pnlhoapplyClick(Sender: TObject);
    procedure pnlavgcityClick(Sender: TObject);
    procedure pnlminbedClick(Sender: TObject);
    procedure pnlcafirstClick(Sender: TObject);
    procedure pnlcapriorClick(Sender: TObject);
    procedure pnlcanextClick(Sender: TObject);
    procedure pnlcalastClick(Sender: TObject);
    procedure pnlcadeleteClick(Sender: TObject);
    procedure dbgCalenderDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure pnlcadoneClick(Sender: TObject);
    procedure pnlcaclientClick(Sender: TObject);
    procedure pnlcaclearClick(Sender: TObject);
    procedure pnlcahouseClick(Sender: TObject);
    procedure cmbcarefSelect(Sender: TObject);
    procedure pnlcasearchClick(Sender: TObject);
    procedure pnlcareportClick(Sender: TObject);
    procedure pnlcaaucClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure clientinput;  //procedures to fill input components with selected record's information
    procedure housesinput;
    function checkstring(sline: string) : boolean;  //function to check if value is string
    function checkint(sline: string): boolean; //function to check if value is integer
    function checkclient: boolean; //function to check whether info entered is valid for the clients page
    procedure closememo(sender: tobject);  //procedure to close contact details memo
    function checkhouses: boolean; //function to check whether info entered is valid for the houses page
    procedure clhouseclear; //procedure to clear input fields and query everything from houses table
    function checkbooking: string; //function to check whether info entered is valid for a new booking and what type of booking it is
    procedure sizecal; //procedure to resize columns in calender table when using sql
  end;

var
  frmMain: TfrmMain;
  lbllogin1: TLabel; //create dynamic labels
  lbllogin2: TLabel;
  memcontact: TMemo;  //create dynamic memo and button
  btncontact: TButton;
  badm: boolean; //global variable to know whether the user is admin or a client
  sfirst, slast, sID: string; //global variables for use in bookings
  objFilter: tFilter; //Object used for filtering

implementation

{$R *.dfm}


procedure TfrmMain.cbxShowClick(Sender: TObject);
begin

if cbxshow.checked=true then  //make characters in editbox visible if checked
    edtpassword.PasswordChar:= #0

else if cbxshow.checked=false then //hide characters in editbox if not checked
  edtpassword.PasswordChar:= '*';

end;



function TfrmMain.checkbooking: string;
var
sref, sdate: string;
begin
sref:= cmbcaref.text;  //initialize variables
sdate:= datetostr(dtpcadate.Date);

with datamodulemain do
begin

 tblhouses.first;

 while not tblhouses.eof do
   begin

      if sref=tblhouses['ReferenceCode'] then //check if reference code matches one in housestable
          begin

            if (strtodate(sdate)>=tblhouses['StartingDate']) and (strtodate(sdate)<=tblhouses['EndingDate']) then   //if the date is between the start and ending date
               begin
                  result:= 'Tour';
                  exit;
               end

            else if sdate=tblhouses['AuctionDate'] then  //if the date is on the day of the auction
               begin
                  result:= 'Auction';
                  exit;
               end

            else
              begin
                showmessage('Please enter a valid Date'); //if date is not found in houses table then show error message
                result:= 'None';
                dtpcadate.date:= date; //reset input component
                exit;
              end;


          end;

     tblhouses.Next;
   end;

end;

end;

function TfrmMain.checkclient: boolean;
begin

//check if all editboxes are filled
if (edtclname.text='') or (edtclsurname.text='') or (edtclphone.text='') or (edtclemail.text='')  then
   begin
     showmessage('Please enter all information');
     exit;
   end;

//cellphone length must be 10 digits
if length(edtclphone.Text)<>10 then
  begin
    showmessage('Please enter a 10 digit cellphone number');
    exit;
  end;

//check if compatible string types
if (checkstring(edtclname.Text)=false) or (checkstring(edtclsurname.Text)=false) then
  begin
    showmessage('Please only enter letters for your name and surname');
    exit;
  end;

//check if phone number only consists out of integers
if checkint(edtclphone.Text)=false then
  begin
    showmessage('Please only enter numbers for your phone number');
    exit;
  end;

//check if email address is valid
if pos('@', edtclemail.text) = 0 then
    begin
      showmessage('Please enter a valid E-Mail address');
      exit;
    end;

result:= true; //returns true if all info is valid

end;

function TfrmMain.checkhouses: boolean;
begin

//check if all editboxes are filled
if (edthorealtor.text='') or (edthostartprice.text='') or (edthoaddress.text='') or (edthocity.text='') then
   begin
     showmessage('Please enter all information');
     exit;
   end;

//check if compatible string types
if (checkstring(edthorealtor.Text)=false) or (checkstring(edthocity.Text)=false) then
  begin
    showmessage('Please only enter letters for Realtor and City field');
    exit;
  end;

//check if starting price only consists out of integers
if (checkint(edthostartprice.Text)=false) then
  begin
    showmessage('Please only enter numbers for the Start Price of the house');
    exit;
  end;


result:= true; //returns true if all info is valid

end;

function TfrmMain.checkint(sline: string): boolean;
var
 i: integer;
begin

for I := 1 to length(sline) do
   begin

      if not (sline[i] in ['0'..'9']) then //check if only integers is in sline
         begin
           result:= false; //return false if not
           exit
         end

      else
        result:= true;

   end;

end;

function TfrmMain.checkstring(sline: string): boolean;
var
 i: integer;
begin

sline:= uppercase(sline);//turn sline into everything uppercase

for I := 1 to length(sline) do
   begin

      if not ((sline[i] in ['A'..'Z']) or (sline[i]=' ')) then //check if only letters is in sline
         begin
           result:= false; //return false if not
           exit
         end

      else
        result:= true;

   end;

end;

procedure TfrmMain.clhouseclear;
  var
  i:integer;
begin

with datamodulemain do //query that shows all information
begin
  qryHouses.Close;
  qryHouses.SQL.Text:= 'Select ReferenceCode, Realtor, Format(StartingCost, "currency") AS [StartingCost], StartingDate, EndingDate, AuctionDate, Address, City, Bedrooms, Bathrooms, PreviousOwners, SolarPanels From Houses Order By ReferenceCode';
  qryHouses.Open;
  dbgclhouses.Columns[2].Width:= 150;
end;

//reset all input fields
cbxsolar.Checked:= false;
edtmin.Text:= '';
edtmax.Text:= '';
cmbcity.ItemIndex:= -1;

end;

procedure TfrmMain.ClientConnection(Sender: TObject);
begin
//connect the datagrids to the data sources

with dbgClients do  //set column widths
begin
DataSource := datamodulemain.dscClients;
Columns[0].width:= 80;
Columns[1].width:= 170;
Columns[2].width:= 170;
Columns[3].width:= 120;
Columns[4].width:= 230;
Columns[5].width:= 140;

end;


with dbgcalender do   //set column widths
begin
DataSource := datamodulemain.dsccalender;
Columns[0].width:= 191;
Columns[1].width:= 191;
Columns[2].width:= 191;
Columns[3].width:= 191;
Columns[4].width:= 191;
end;


with dbghouses do  //set column widths
begin
DataSource := datamodulemain.dschouses;
Columns[0].width:= 90;
Columns[1].width:= 120;
Columns[2].width:= 90;
Columns[3].width:= 80;
Columns[4].width:= 80;
Columns[5].width:= 80;
Columns[6].width:= 150;
Columns[7].width:= 120;
Columns[8].width:= 65;
Columns[9].width:= 65;
Columns[10].width:= 100;
Columns[11].width:= 80;
end;


//sort ID columns in ascending order
datamodulemain.tblClients.sort:= 'ClientID ASC';
datamodulemain.tblhouses.sort:= 'ReferenceCode ASC';


//Set up Query Connection
dbgcalender.DataSource:= datamodulemain.dscquerycal;
dbgclhouses.DataSource:= datamodulemain.dscqryhouses;
end;



procedure TfrmMain.clientinput;
begin
//fill input components when procedure is called
edtclname.Text:= datamodulemain.tblclients['FirstName'];
edtclsurname.Text:= datamodulemain.tblclients['Surname'];
edtclphone.Text:= datamodulemain.tblclients['PhoneNumber'];
edtclemail.Text:= datamodulemain.tblclients['eMail'];
speclpurchased.Value:= datamodulemain.tblclients['HousesPurchased'];
end;

procedure TfrmMain.closememo(sender: tobject);
begin
FreeAndNil(memcontact); //close dynamic memo and button
FreeAndNil(btncontact);
end;



procedure TfrmMain.cmbcarefSelect(Sender: TObject);
begin

with datamodulemain do
begin
  tblhouses.First;
  lblcastart.Visible:= true; //make labels visible
  lblcaend.Visible:= true;
  lblcaauc.Visible:= true;

  while not tblhouses.eof do //loop through houses table until it matches the reference code
    begin

      if cmbcaref.text=tblhouses['ReferenceCode'] then
        begin
          lblcastart.Caption:= 'Tours Start: ' + formatdatetime('ddd d mmm yyy' ,tblhouses['StartingDate']); //add dates to labels to minimize user error
          lblcaend.caption:= 'Tours End: ' + formatdatetime('ddd d mmm yyy' ,tblhouses['EndingDate']);
          lblcaauc.Caption:= 'Auction Day: ' + formatdatetime('ddd d mmm yyy' ,tblhouses['AuctionDate']);
          exit;
        end;

       tblhouses.Next;
    end;

end;

end;


procedure TfrmMain.dbgCalenderDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
if gdselected in state then  //Change colour of currently selected cell when selected
  begin
    dbgcalender.canvas.font.Color := clwhite;
    dbgcalender.Canvas.Brush.Color:= clwebdarkseagreen;
    dbgcalender.Canvas.FillRect(rect);
    dbgcalender.defaultdrawcolumnCell(Rect, DataCol, Column, State);
  end

 else
  begin
    dbgcalender.canvas.font.Color := clblack;  //Normal colours when not selected
    dbgcalender.Canvas.Brush.Color:= clwhite;
    dbgcalender.Canvas.FillRect(rect);
    dbgcalender.defaultdrawcolumnCell(Rect, DataCol, Column, State);
  end;
end;

procedure TfrmMain.dbgclhousesDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
if gdselected in state then  //Change colour of currently selected cell when selected
  begin
    dbgclhouses.canvas.font.Color := clwhite;
    dbgclhouses.Canvas.Brush.Color:= clwebdarkseagreen;
    dbgclhouses.Canvas.FillRect(rect);
    dbgclhouses.defaultdrawcolumnCell(Rect, DataCol, Column, State);
  end

 else
  begin
    dbgclhouses.canvas.font.Color := clblack;  //Normal colours when not selected
    dbgclhouses.Canvas.Brush.Color:= clwhite;
    dbgclhouses.Canvas.FillRect(rect);
    dbgclhouses.defaultdrawcolumnCell(Rect, DataCol, Column, State);
  end;
end;

procedure TfrmMain.dbgClientsCellClick(Column: TColumn);
begin
clientinput; //fill input components with selected record's info
end;


procedure TfrmMain.dbgClientsDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
 if gdselected in state then  //Change colour of currently selected cell when selected
  begin
    dbgclients.canvas.font.Color := clwhite;
    dbgclients.Canvas.Brush.Color:= clwebdarkseagreen;
    dbgclients.Canvas.FillRect(rect);
    dbgclients.defaultdrawcolumnCell(Rect, DataCol, Column, State);
  end

 else
  begin
    dbgclients.canvas.font.Color := clblack;  //Normal colours when not selected
    dbgclients.Canvas.Brush.Color:= clwhite;
    dbgclients.Canvas.FillRect(rect);
    dbgclients.defaultdrawcolumnCell(Rect, DataCol, Column, State);
  end;

end;

procedure TfrmMain.dbgClientsMouseWheelUp(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
datamodulemain.tblClients.prior;
clientinput;    //Go back one, fill info in input components and then go one forward to ensure the correct sequences of all the the code
datamodulemain.tblClients.Next;
end;

procedure TfrmMain.dbgHousesCellClick(Column: TColumn);
begin
housesinput; //fill input components with selected record's info
end;

procedure TfrmMain.dbgHousesDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
if gdselected in state then  //Change colour of currently selected cell when selected
  begin
    dbghouses.canvas.font.Color := clwhite;
    dbghouses.Canvas.Brush.Color:= clwebdarkseagreen;
    dbghouses.Canvas.FillRect(rect);
    dbghouses.defaultdrawcolumnCell(Rect, DataCol, Column, State);
  end

 else
  begin
    dbghouses.canvas.font.Color := clblack;  //Normal colours when not selected
    dbghouses.Canvas.Brush.Color:= clwhite;
    dbghouses.Canvas.FillRect(rect);
    dbghouses.defaultdrawcolumnCell(Rect, DataCol, Column, State);
  end;
end;

procedure TfrmMain.dbgHousesMouseWheelDown(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
datamodulemain.tblhouses.Next;
housesinput; //Go forward one, fill info in input components and then go one back to ensure the correct sequences of all the the code
datamodulemain.tblhouses.prior;
end;

procedure TfrmMain.dbgHousesMouseWheelUp(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
datamodulemain.tblhouses.prior;
housesinput; //Go forward one, fill info in input components and then go one back to ensure the correct sequences of all the the code
datamodulemain.tblhouses.Next;
end;



procedure TfrmMain.dbgClientsMouseWheelDown(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
datamodulemain.tblClients.Next;
clientinput; //Go forward one, fill info in input components and then go one back to ensure the correct sequences of all the the code
datamodulemain.tblClients.prior;
end;

procedure TfrmMain.FormActivate(Sender: TObject);
begin
pagecontrol.ActivePageIndex:= 0;
//hide panels until logged in
edtusername.setfocus;
pnlToClients.Visible:= false;
pnlToCalender.Visible:= false;
pnlToHouses.Visible:= false;
pnlLogout.visible:= false;
pnllogin.Visible:= true;
pnlregister.Visible:= true;

//create dynamic labels
lbllogin1:= Tlabel.Create(lbllogin1);
lbllogin2:= Tlabel.Create(lbllogin2);

end;



procedure TfrmMain.housesinput;
begin
//fill input components when procedure is called
edthorealtor.Text:= datamodulemain.tblhouses['Realtor'];
edthostartprice.text:= datamodulemain.tblhouses['StartingCost'];
dtphostart.date:= datamodulemain.tblhouses['StartingDate'];
dtphoend.date:= datamodulemain.tblhouses['EndingDate'];
dtphoauction.date:= datamodulemain.tblhouses['AuctionDate'];
edthoaddress.text:= datamodulemain.tblhouses['Address'];
edthocity.text:= datamodulemain.tblhouses['City'];
spehobedrooms.value:= datamodulemain.tblhouses['Bedrooms'];
spehobathrooms.Value:= datamodulemain.tblhouses['Bathrooms'];
spehoprev.Value:= datamodulemain.tblhouses['PreviousOwners'];

if datamodulemain.tblhouses['SolarPanels']= 'Yes' then //state yes or no depending on which radio button is selected
  begin
   radhoyes.Checked:= true;
   radhono.Checked:= false;
  end

else
  begin
   radhoyes.Checked:= false;
   radhono.Checked:= true;
  end;

end;

procedure TfrmMain.pnlclearClick(Sender: TObject); //Query to show all records in clienthouses table
begin
clhouseclear; //run procedure to clear input fields and query all data from houses table

end;

procedure TfrmMain.pnlcaaucClick(Sender: TObject);
begin
//query all records of how many auctions each client has booked
datamodulemain.qrycal.Close;
datamodulemain.qrycal.SQL.Text:= 'Select Clients.ClientID, COUNT(Calender.CalenderID) AS [Amount Of Auctions] From Clients, Calender Where (Clients.ClientID=Calender.ClientID) AND (Calender.Reason="Auction") Group By Clients.ClientID';
datamodulemain.qrycal.Open;
dbgcalender.Columns[0].Width:= 460;  //resize columns
dbgcalender.Columns[1].Width:= 460;
end;

procedure TfrmMain.pnlcaclearClick(Sender: TObject);
begin
//query all records from Calender
datamodulemain.qrycal.Close;
datamodulemain.qrycal.SQL.Text:= 'Select * From Calender Order By CalenderID';
datamodulemain.qrycal.Open;
sizecal; //resize columns
end;

procedure TfrmMain.pnlcaclientClick(Sender: TObject);
var
sclient: string;
bval: boolean;
begin
sclient:= inputbox('Search Client','Search for specific Client by entering ClientID','CL'); //get ClientID that needs to be searched for

with datamodulemain do
begin
  tblclients.First;
  bval:= false;

  while not tblclients.eof do //loop through clienttable to determine whether ClientID is valid
    begin

      if sclient=tblclients['ClientID'] then
        bval:= true;

      tblclients.Next;
    end;

if bval=false then //if ClientID wasnt found then show error message
  begin
    showmessage('Please enter valid ClientID');
    exit;
  end;

//query all records from related ClientID
qrycal.Close;
qrycal.SQL.Text:= 'Select * From Calender Where ClientID LIKE "' + sclient + '" ';
qrycal.Open;
sizecal; //resize columns

end;


end;

procedure TfrmMain.pnlcadeleteClick(Sender: TObject);
begin

if messagedlg('Are you sure you want to delete the current booking?' , mtWarning, [mbYES, mbNO], 0)= mrYES then  //only delete if clicked yes
    begin
       datamodulemain.qrycal.Delete;
       datamodulemain.tblCalender.Delete;
       showmessage('Successfully Deleted!');

       datamodulemain.qrycal.Close; //display query which contains all bookings of client when logged in
       datamodulemain.qrycal.SQL.Text:= 'Select DateOfBooking, ReferenceCode, Reason From Calender Where ClientID LIKE "' + sID + '" Order By DateOfBooking ';
       datamodulemain.qrycal.Open;
    end;

datamodulemain.tblcalender.Close; //loads updated table
datamodulemain.tblCalender.open;
dbgcalender.Columns[0].Width:= 310;  //resize columns
dbgcalender.Columns[1].Width:= 315;
dbgcalender.Columns[2].Width:= 310;

end;

procedure TfrmMain.pnlcadoneClick(Sender: TObject);
var
  inew, imax: Integer;
  snew: string;
begin

if checkbooking='None' then //run function that will check whether all info entered is valid; if not then exit;
  exit;


with datamodulemain do
begin

   tblcalender.First;
   while not tblcalender.eof do
     begin

        if (qrycal['ReferenceCode']=cmbcaref.Text) then //check if there is already a tour booked with the relevant house
           begin

             if (tblcalender['DateOfBooking']=dtpcadate.date) or ((checkbooking='Tour') and (tblcalender['Reason']='Tour')) then //You can only book one tour and one auction as there is only one auction per house
                begin
                  showmessage('You can only book one tour per house');
                  exit;
                end;
           end;


       tblcalender.Next;
     end;


  tblcalender.First;
  imax:= strtoint(copy(datamodulemain.tblcalender['CalenderID'],3,3));//set imax to first record

  while not tblcalender.eof do
     begin

        if strtoint(copy(datamodulemain.tblcalender['CalenderID'],3,3))>imax then //make imax=new record if it is bigger than the already existing imax
           begin
              imax:= strtoint(copy(datamodulemain.tblcalender['CalenderID'],3,3))
           end;

       tblcalender.Next;
     end;

  inew:= imax +1;
  snew:= inttostr(inew);
end;

if length(snew)=1 then //turning the number into a 3 digit number by adding '0' in front of the number
   snew:= '00' + snew

else if length(snew)=2 then
  snew:= '0' + snew;

//fill input components when procedure is called
with datamodulemain do
  begin
    tblcalender.insert;
    tblcalender['CalenderID']:= 'CA' + snew;
    tblcalender['ReferenceCode']:= cmbcaref.Text;
    tblcalender['DateOfBooking']:= dtpcadate.date;
    tblcalender['Reason']:= checkbooking;
    tblcalender['ClientID']:= sID;
    tblcalender.post;
    showmessage('Booking made Successfully');
    cmbcaref.itemindex:= -1;  //reset input components
    dtpcadate.date:= date;
    lblcastart.Visible:= false;
    lblcaend.Visible:= false;
    lblcaauc.Visible:= false;

    qrycal.Close; //display query which contains all bookings of client when logged in
    qrycal.SQL.Text:= 'Select DateOfBooking, ReferenceCode, Reason From Calender Where ClientID LIKE "' + sID + '" Order By DateOfBooking';
    qrycal.Open;

    qrycal.First;
    tblcalender.Close; //loads updated table
    tblCalender.open;

    dbgcalender.Columns[0].Width:= 310;  //resize columns
    dbgcalender.Columns[1].Width:= 315;
    dbgcalender.Columns[2].Width:= 310;
  end;


end;

procedure TfrmMain.pnlcafirstClick(Sender: TObject);
begin
datamodulemain.qrycal.first; //go to first record
end;

procedure TfrmMain.pnlcahouseClick(Sender: TObject);
var
shouse: string;
bval: boolean;
begin
shouse:= inputbox('Search Houses','Search for specific House by entering ReferenceCode',''); //get RefernceCode that needs to be searched for

with datamodulemain do
begin
  tblhouses.First;
  bval:= false;

  while not tblhouses.eof do //loop through houses table to determine whether ReferenceCode is valid
    begin

      if shouse=tblhouses['ReferenceCode'] then
        bval:= true;

      tblhouses.Next;
    end;

if bval=false then //if ReferenceCode wasnt found then show error message
  begin
    showmessage('Please enter valid Reference Code');
    exit;
  end;

//query all records from related ReferenceCode
qrycal.Close;
qrycal.SQL.Text:= 'Select * From Calender Where ReferenceCode LIKE "' + shouse + '" ';
qrycal.Open;

sizecal; //resize columns

tblhouses.First;
end;
end;

procedure TfrmMain.pnlcalastClick(Sender: TObject);
begin
datamodulemain.qrycal.last; //go to last record
end;

procedure TfrmMain.pnlcanextClick(Sender: TObject);
begin
datamodulemain.qrycal.next; //go to next record
end;

procedure TfrmMain.pnlcapriorClick(Sender: TObject);
begin
datamodulemain.qrycal.prior; //go to prior record
end;

procedure TfrmMain.pnlcareportClick(Sender: TObject);
begin

frmreport.ShowModal; //ensures that only frmreport can be used when clicked on button

end;

procedure TfrmMain.pnlcasearchClick(Sender: TObject);
var
icount: integer;
begin
icount:=0;

with datamodulemain do
begin

   tblcalender.First;

   while not tblcalender.eof do
     begin

        if (tblcalender['ReferenceCode']=qrycal['ReferenceCode']) and (tblCalender['Reason']='Auction') then //increment a counter each time the relevant reference code is encountered and Auction as reason
           begin
              inc(icount);
           end;

       tblcalender.Next;
     end;

showmessage('The overall amount of Auction bookings for House ' + qrycal['ReferenceCode'] + ' by all clients are: ' + inttostr(icount));

end;

end;

procedure TfrmMain.pnlcldeleteClick(Sender: TObject);
begin

if messagedlg('Are you sure you want to delete the current record?' , mtWarning, [mbYES, mbNO], 0)= mrYES then  //only delete if clicked yes
    begin
       datamodulemain.tblClients.Delete;
       showmessage('Successfully Deleted!');
    end;

clientinput; //update inputs with new selected record
end;

procedure TfrmMain.pnlclfirstClick(Sender: TObject);
begin
datamodulemain.tblClients.First; //go to first record
clientinput; //update input components with new currently selcted record;
end;

procedure TfrmMain.pnlclinsertClick(Sender: TObject);
var
snew: string;
inew, imax: integer;
begin
if checkclient=false then //run function that will check whether all info entered is valid; if not then exit
  exit;

with datamodulemain do
begin

  tblclients.First;
  imax:= strtoint(copy(datamodulemain.tblclients['ClientID'],3,3));//set imax to first record

  while not tblclients.eof do
     begin

        if strtoint(copy(datamodulemain.tblclients['ClientID'],3,3))>imax then //make imax=new record if it is bigger than the already existing imax
           begin
              imax:= strtoint(copy(datamodulemain.tblclients['ClientID'],3,3))
           end;

       tblclients.Next;
     end;
end;

inew:= imax +1;
snew:= inttostr(inew);

if length(snew)=1 then //turning the number into a 3 digit number by adding '0' in front of the number
   snew:= '00' + snew

else if length(snew)=2 then
  snew:= '0' + snew;


with datamodulemain do
  begin
    //add values from input components into database
    tblclients.insert;
    tblclients['ClientID']:= 'CL'+ snew;
    tblclients['FirstName']:= edtclname.Text;
    tblclients['Surname']:= edtclsurname.Text;
    tblclients['PhoneNumber']:= edtclphone.Text;
    tblclients['eMail']:= edtclemail.Text;
    tblclients['HousesPurchased']:= speclpurchased.Value;

    tblclients.post;
  end;

showmessage('New Record Inserted');

end;

procedure TfrmMain.pnlcllastClick(Sender: TObject);
begin
datamodulemain.tblClients.last; //go to last record
clientinput; //update input components with new currently selcted record;
end;

procedure TfrmMain.pnlclnextClick(Sender: TObject);
begin
datamodulemain.tblClients.next;  //go to next record
clientinput; //update input components with new currently selcted record;
end;

procedure TfrmMain.pnlclpriorClick(Sender: TObject);
begin
datamodulemain.tblClients.prior;  //go to previous record
clientinput; //update input components with new currently selcted record;
end;

procedure TfrmMain.pnlclupdateClick(Sender: TObject);
begin

if checkclient=false then //run function that will check whether all info entered is valid; if not then exit
  exit;

with datamodulemain do
  begin
    //update table
    tblclients.edit;
    tblclients['FirstName']:= edtclname.Text;
    tblclients['Surname']:= edtclsurname.Text;
    tblclients['PhoneNumber']:= edtclphone.Text;
    tblclients['eMail']:= edtclemail.Text;
    tblclients['HousesPurchased']:= speclpurchased.Value;
    tblclients.post;
  end;

showmessage('Successfully Updated!');


end;

procedure TfrmMain.pnlcontactClick(Sender: TObject);
begin

memcontact:= Tmemo.Create(pnlcontact); //create dynamic memo to display contact details

with memcontact do
  begin
    width:= 400;
    height:= 400;
    left:= 290;
    top:= 110;
    parent:= pnlhome;
    font.Size:= 15;
    font.Color:= clwebdarkkhaki;
    readonly:= true;
    lines.Clear;
    lines.Add('---------------CONTACT DETAILS--------------');
    lines.Add('');
    lines.Add('Phone Number: 067 485 3922');
    lines.Add('');
    lines.Add('E-Mail Address: duffinauctions@gmail.com');
    lines.Add('');
    lines.Add('Address: 10 Accent Avenue, Summerstrand, Port Elizabeth, 6001');
    lines.Add('');
    lines.Add('Office Hours: Weekdays 8:00-17:00');

  end;

btncontact:= tbutton.Create(pnlcontact);  //create dynamic button to close contact detaills

with btncontact do
  begin
    width:= 200;
    height:= 35;
    left:= 400;
    top:= 465;
    parent:= pnlhome;
    caption:= 'DONE';
    font.Style:= [fsbold];
    font.Size:= 15;
    onclick:= closememo;
  end;


end;

procedure TfrmMain.pnlhodeleteClick(Sender: TObject);
begin

if messagedlg('Are you sure you want to delete the current record?' , mtWarning, [mbYES, mbNO], 0)= mrYES then  //only delete if clicked yes
    begin
       datamodulemain.tblhouses.Delete;
       showmessage('Successfully Deleted!');
    end;

housesinput; //update inputs with new selected record
end;

procedure TfrmMain.pnlhofirstClick(Sender: TObject);
begin
datamodulemain.tblhouses.First; //go to first record
housesinput; //update input components with new currently selcted record;
end;

procedure TfrmMain.pnlhoinsertClick(Sender: TObject);
var
  i: Integer;
  sref: string;
begin

if checkhouses=false then //run function that will check whether all info entered is valid; if not then exit
  exit;

sref:= '';  //initialize variable used to store new reference code

for i := 1 to 2 do  //get random first two uppercase letters
  begin
     sref:= sref + char(randomrange(65,91));
  end;

for i := 1 to 3 do //get random 3 numbers at end of the code
  begin
     sref:= sref + inttostr(randomrange(1,10));
  end;


//fill input components when procedure is called
with datamodulemain do
  begin
    tblHouses.insert;
    tblHouses['ReferenceCode']:= sref;
    tblhouses['Realtor']:= edthorealtor.Text;
    tblhouses['StartingCost']:= edthostartprice.Text;
    tblhouses['StartingDate']:= dtphostart.date;
    tblhouses['EndingDate']:= dtphoend.date;
    tblhouses['AuctionDate']:= dtphoauction.date;
    tblhouses['Address']:= edthoaddress.text;
    tblhouses['City']:= edthocity.text;
    tblhouses['Bedrooms']:= spehobedrooms.value;
    tblhouses['Bathrooms']:= spehobathrooms.Value;
    tblhouses['PreviousOwners']:= spehoprev.Value;

    if (radhoyes.Checked= true) and (radhono.Checked= false) then //write yes/no to file depending on the radio button selected
       tblhouses['SolarPanels']:= 'Yes'


    else
       tblhouses['SolarPanels']:= 'No';

    tblHouses.post;
  end;

showmessage('New Record Inserted');

end;

procedure TfrmMain.pnlholastClick(Sender: TObject);
begin
datamodulemain.tblhouses.last; //go to last record
housesinput; //update input components with new currently selcted record;
end;

procedure TfrmMain.pnlhonextClick(Sender: TObject);
begin
datamodulemain.tblhouses.next;  //go to next record
housesinput; //update input components with new currently selcted record;
end;

procedure TfrmMain.pnlhopriorClick(Sender: TObject);
begin
datamodulemain.tblhouses.prior;  //go to previous record
housesinput; //update input components with new currently selcted record;
end;


procedure TfrmMain.pnlhoapplyClick(Sender: TObject);
var
imin, imax: integer;
begin

datamodulemain.tblhouses.first;

if (edtmin.Text='') then //set min var to 0 to feed in an integer value for the class
 imin:=0

else
 imin:= strtoint(edtmin.Text);

if (edtmax.Text='') then //set max var to 0 to feed in an integer value for the class
 imax:=0

else
 imax:= strtoint(edtmax.Text);


objFilter:= tFilter.Create(cmbcity.text, imin, imax, cbxsolar.checked); //class used to filter table; instantiate object

with datamodulemain do
begin
  qryHouses.Close;    //sql used with class object tFilter to display filtered results
  qryHouses.SQL.Text:= ' Select ReferenceCode, Realtor, Format(StartingCost, "currency") AS [StartingCost], StartingDate, EndingDate, AuctionDate, Address, City, Bedrooms, Bathrooms, PreviousOwners, SolarPanels From Houses Where ' + objfilter.getstring(objFilter.city, objfilter.price) + ' Order By ReferenceCode ';
  qryHouses.Open;
  dbgclhouses.Columns[2].Width:= 150; //resize column

end;

end;

procedure TfrmMain.pnlhoclfirstClick(Sender: TObject);
begin
datamodulemain.qryhouses.First; //go to first record
end;

procedure TfrmMain.pnlhocllastClick(Sender: TObject);
begin
datamodulemain.qryhouses.last; //go to last record
end;

procedure TfrmMain.pnlhoclnextClick(Sender: TObject);
begin
datamodulemain.qryhouses.next; //go to next record
end;

procedure TfrmMain.pnlhoclpriorClick(Sender: TObject);
begin
datamodulemain.qryhouses.prior; //go to prior record
end;

procedure TfrmMain.pnlhoupdateClick(Sender: TObject);
begin

if checkhouses=false then //run function that will check whether all info entered is valid; if not then exit
  exit;

with datamodulemain do
  begin
    //update table
    tblhouses.edit;
    tblhouses['Realtor']:= edthorealtor.Text;
    tblhouses['StartingCost']:= edthostartprice.Text;
    tblhouses['StartingDate']:= dtphostart.date;
    tblhouses['EndingDate']:= dtphoend.date;
    tblhouses['AuctionDate']:= dtphoauction.date;
    tblhouses['Address']:= edthoaddress.text;
    tblhouses['City']:= edthocity.text;
    tblhouses['Bedrooms']:= spehobedrooms.value;
    tblhouses['Bathrooms']:= spehobathrooms.Value;
    tblhouses['PreviousOwners']:= spehoprev.Value;

    if (radhoyes.Checked= true) and (radhono.Checked= false) then //write yes/no to file depending on the radio button selected
       tblhouses['SolarPanels']:= 'Yes'


    else
       tblhouses['SolarPanels']:= 'No';

    tblhouses.post;
  end;

showmessage('Successfully Updated!');
end;

procedure TfrmMain.pnlLogInClick(Sender: TObject);
var
myfile: textfile;
susername, spass, sline, susernamefile, spassfile: string;
bexist: boolean;
begin
bexist:= false;
badm:= false;
edtusername.setfocus;
lblmessage.caption:= 'Please log in';

//check whether all information is entered
if (edtusername.text='') or (edtpassword.text='') then
   begin
     showmessage('Please enter all details');
     exit;
   end;

//get information from textfile to check whether the username and password matches so that the user can log in
assignfile(myfile,'login.txt');
reset(myfile);

susername:= edtusername.text; //get input
spass:= edtpassword.text;

while not eof(myfile) do
  begin
     readln(myfile,sline);  //read lines from textfile
     sfirst:= copy(sline,1,pos(',', sline)-1); //get first and last name from textfile and store in global variable for later use in bookings
     delete(sline,1,pos(',',sline));
     slast:= copy(sline,1,pos(';', sline)-1);
     delete(sline,1,pos('/',sline));
     spassfile:= copy(sline,1,pos(':',sline)-1);  //get password and username from file
     delete(sline,1,pos(':',sline));
     susernamefile:= sline;

     if (spass=spassfile) and (susername=susernamefile) then  //checks whether username and password matches
        begin
            //make panels accesible once user is logged in
            pnlToClients.Visible:= false;
            pnltocalender.Visible:= true;
            pnltohouses.Visible:= true;
            pnlregister.Visible:= false;
            pnllogin.visible:= false;
            pnllogout.visible:= true;

            //change panel's properties when logged in only as a client
            pnltohouses.Left:= 480;
            pnltocalender.left:= 313;

          if copy(susername,1,3)='adm' then  //only make the clients page available to admin users
              begin
                 badm:= true;
                 pnltoclients.Visible:= true;
                 pnltohouses.Left:= 405;
                 pnltocalender.left:= 233;
                 pnltoclients.Left:= 575;
              end;


          // set dynamic label when user logged in
          lbllogin1.visible:= true;
          lbllogin2.visible:= true;

          with lbllogin1 do
          begin
            if badm=true then
              caption:= 'LOGGED IN AS ADMIN'

            else
              caption:= 'LOGGED IN AS CLIENT';

            left:= 760;
            top:= 8;
            width:= 180;
            height:= 22;
            font.Size:= 12;
            font.Color:= clwhite;
            font.Style:= [fsBold];
            parent:= pnlcover;
          end;

          with lbllogin2 do
          begin
            caption:= edtusername.text;
            left:= 760;
            top:= 26;
            width:= 180;
            height:= 22;
            font.Size:= 12;
            font.Color:= clwhite;
            font.Style:= [fsBold];
            parent:= pnlcover;
          end;

          lblmessage.Caption:= 'Welcome ' + sfirst + ' ' + slast; //display welcome message if username exists and password is correct
          bexist:= true; //make boolean true

          edtusername.clear;  //clear inputs
          edtpassword.clear;
          edtusername.setfocus;
          closefile(myfile);
          exit;
        end

     else if (spass<>spassfile) and (susername=susernamefile)  then //if username does exist but password is wrong, then display error message
        begin
            lblmessage.Caption:= 'Whoops! Your password is incorrect';
            bexist:= true; //make boolean true

            edtpassword.clear; //clear input
            closefile(myfile);
            edtpassword.setfocus;
            exit;
        end;

  end;

//display error message if username does not exist
if bexist=false then
  begin

     edtusername.clear;  //clear inputs
     edtpassword.clear;
     closefile(myfile);

    //runs frmregister when clicked on 'Yes' to register new user
    if MessageDlg('Whoops! ' + susername + ' does not exist, would you like to register?',TMsgDlgType.mtError,mbYesNo,0)=mrYes then
      begin
         frmRegister.ShowModal;
      end;

  end;

end;

procedure TfrmMain.pnlLogOutClick(Sender: TObject);
begin
//hide panels until logged in again
pnlToClients.Visible:= false;
pnltohouses.Visible:= false;
pnltocalender.Visible:= false;
pnlLogin.visible:= true;
pnlLogout.visible:= false;
pnlregister.Visible:= true;
lblmessage.caption:= 'Please log in';
pagecontrol.ActivePageIndex:= 0;

//hide dynamic labels once logged out
lbllogin1.visible:= false;
lbllogin2.visible:= false;

end;


procedure TfrmMain.pnlminbedClick(Sender: TObject);
begin

with datamodulemain do //query that shows minimum cost of house for the amount of bedrooms
begin
  qryHouses.Close;
  qryHouses.SQL.Text:= 'Select Bedrooms, FORMAT(MIN(StartingCost), "currency" ) AS [Minimum Cost Per Bedroom Amount] From Houses Group By Bedrooms';
  qryHouses.Open;
end;

end;

procedure TfrmMain.pnlavgcityClick(Sender: TObject);
begin

with datamodulemain do //query that shows avergae starting cost per city
begin
  qryHouses.Close;
  qryHouses.SQL.Text:= 'Select City, FORMAT(AVG(StartingCost), "currency" ) AS [Average Starting Price] From Houses Group By City';
  qryHouses.Open;
end;

end;

procedure TfrmMain.pnlRegisterClick(Sender: TObject);
begin
frmRegister.ShowModal; //ensures that only frmregister can be used when clicked on register
end;

procedure TfrmMain.pnlToCalenderClick(Sender: TObject);
var
icount: integer;
begin
pnlcaclient.Visible:= false; //only show when logged into admin account
pnlcahouse.Visible:=false;
pnlcacover.Visible:= false;
pnlcareport.Visible:= false;
pnlcaclear.Visible:= false;
pnlcaauc.Visible:= false;
pageControl.ActivePageIndex:= 1; //go to calender page
cmbcaref.itemindex:= -1;  //reset input components
dtpcadate.date:= date;
lblcastart.Visible:= false;
lblcaend.Visible:= false;
lblcaauc.Visible:= false;

if badm=true then
     begin
        pnlcaclient.Visible:= true; //cover up client components
        pnlcahouse.Visible:= true;
        pnlcacover.Visible:= true;
        pnlcareport.Visible:= true;
        pnlcaclear.Visible:= true;
        pnlcaauc.Visible:= true;
        datamodulemain.qrycal.Close; //display query which contains all bookings if logged into admin account
        datamodulemain.qrycal.SQL.Text:= 'Select * From Calender Order By CalenderID';
        datamodulemain.qrycal.Open;
        sizecal; //resize coloumns
        exit;
     end;


with datamodulemain do
  begin
    tblclients.First;

    while not tblclients.eof do
       begin

         if (sfirst=tblclients['FirstName']) and (slast=tblclients['Surname']) then //loop through clients table until the first and last name(obtained through login procedure) match one in the table to determine what the client's ClientID is
           begin
             sID:= tblclients['ClientID'];
           end;

         tblclients.Next;
       end;

    qrycal.Close; //display query which contains all bookings of client when logged in
    qrycal.SQL.Text:= 'Select DateOfBooking, ReferenceCode, Reason From Calender Where ClientID LIKE "' + sID + '" Order By DateOfBooking';
    qrycal.Open;
    dbgcalender.Columns[0].Width:= 310;  //resize columns
    dbgcalender.Columns[1].Width:= 315;
    dbgcalender.Columns[2].Width:= 310;

    //the following code adds each Rereference Code to the combobox that is used for bookings
    datamodulemain.tblhouses.First;

       while not datamodulemain.tblHouses.Eof do //loop through houses database
         begin
           cmbcaref.Items.add(datamodulemain.tblHouses['ReferenceCode']); //add current reference code to combobox
           datamodulemain.tblHouses.next;
         end;

  datamodulemain.tblhouses.First;

  end;

end;

procedure TfrmMain.pnlToClientsClick(Sender: TObject);
begin
pageControl.ActivePageIndex:= 3; //go to clients page
datamodulemain.tblClients.First;
clientinput; //fill input components with firt record's information
end;

procedure TfrmMain.pnlToHousesClick(Sender: TObject);
var
i, icount: integer;
arrcity: array[1..100] of string;
bvalue: boolean;
begin


if badm=true then
begin
 pageControl.ActivePageIndex:= 2; //go to admin houses page if registering as admin
 datamodulemain.tblhouses.First;
 housesinput; //fill input components with first record's information
end

else
 begin
  pageControl.ActivePageIndex:= 4; //go to clients houses page if registering as client


    //the following code adds each city to the combobox that is used for filtering
    datamodulemain.tblHouses.First;
    arrcity[1]:=datamodulemain.tblHouses['City'];
    datamodulemain.tblHouses.next;
    icount:= 1;

       while not datamodulemain.tblHouses.Eof do //loop through houses database
         begin

           bvalue:= false;  //boolean used to check if the city is already added in the array

           for i := 1 to icount do
             begin

                if arrcity[i]=datamodulemain.tblHouses['City'] then //set the boolean true if the record is already present in array
                   begin
                     bvalue:= true;
                   end;

             end;



           if bvalue=false then  //if the record's city isnt in the array already, then add it and increment icount by 1
              begin
                inc(icount);
                arrcity[icount]:=datamodulemain.tblHouses['City'];
              end;

           datamodulemain.tblHouses.next;

         end;



     for i := 1 to icount do //loops through the array to add each city to the combobox
       begin
        cmbcity.Items.Add(arrcity[i]);
       end;


clhouseclear; //clear input fields and query all data from houses table

end;
end;


procedure TfrmMain.sizecal; //procedure that can be called to resize calender columns
begin
dbgcalender.Columns[0].Width:= 170;
dbgcalender.Columns[1].Width:= 190;
dbgcalender.Columns[2].Width:= 190;
dbgcalender.Columns[3].Width:= 190;
dbgcalender.Columns[4].Width:= 190;
end;

end.
