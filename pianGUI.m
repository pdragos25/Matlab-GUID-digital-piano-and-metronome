function varargout = pianGUI(varargin)
% PIANGUI MATLAB code for pianGUI.fig
%      PIANGUI, by itself, creates a new PIANGUI or raises the existing
%      singleton*.
%
%      H = PIANGUI returns the handle to a new PIANGUI or the handle to
%      the existing singleton*.
%
%      PIANGUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in PIANGUI.M with the given input arguments.
%
%      PIANGUI('Property','Value',...) creates a new PIANGUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before pianGUI_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to pianGUI_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help pianGUI

% Last Modified by GUIDE v2.5 15-Apr-2025 18:07:11

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @pianGUI_OpeningFcn, ...
                   'gui_OutputFcn',  @pianGUI_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before pianGUI is made visible.
function pianGUI_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to pianGUI (see VARARGIN)

ah=axes('unit', 'normalized','position',[0 0 1 1]);
bg=imread('background.jpg');
imagesc(bg);
set(ah, 'handlevisibility','off','visible','off');
uistack(ah,'bottom');

set(handles.durationText, 'String', '0.5');
set(handles.attacktimeEdit, 'String', '0.01');
set(handles.releasetimeText, 'String', '0.7');

% Choose default command line output for pianGUI
handles.output = hObject;

 % Set the close request function
set(handles.figure1, 'CloseRequestFcn', @figure1_CloseRequestFcn);
set(handles.figure1, 'KeyPressFcn', @figure1_KeyPressFcn);

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes pianGUI wait for user response (see UIRESUME)
% uiwait(handles.figure1);

% --- Outputs from this function are returned to the command line.
function varargout = pianGUI_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in buttonC.
function buttonC_Callback(hObject, eventdata, handles)
% hObject    handle to buttonC (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 261.63; 
changeButtonColor(hObject, handles);
playNote(frequency);


% --- Executes on button press in buttonD.
function buttonD_Callback(hObject, eventdata, handles)
% hObject    handle to buttonD (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 293.66; 
changeButtonColor(hObject, handles);
playNote(frequency);


% --- Executes on button press in buttonE.
function buttonE_Callback(hObject, eventdata, handles)
% hObject    handle to buttonE (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 329.63; 
changeButtonColor(hObject, handles);
playNote(frequency);


% --- Executes on button press in buttonF.
function buttonF_Callback(hObject, eventdata, handles)
% hObject    handle to buttonF (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 349.23; 
changeButtonColor(hObject, handles);
playNote(frequency);


% --- Executes on button press in buttonG.
function buttonG_Callback(hObject, eventdata, handles)
% hObject    handle to buttonG (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 392.00; 
changeButtonColor(hObject, handles);
playNote(frequency);


% --- Executes on button press in buttonA.
function buttonA_Callback(hObject, eventdata, handles)
% hObject    handle to buttonA (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 440.00; 
changeButtonColor(hObject, handles);
playNote(frequency);


% --- Executes on button press in buttonB.
function buttonB_Callback(hObject, eventdata, handles)
% hObject    handle to buttonB (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 493.88; 
changeButtonColor(hObject, handles);
playNote(frequency);


% --- Executes on button press in buttonDb.
function buttonDb_Callback(hObject, eventdata, handles)
% hObject    handle to buttonDb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 277.18; 
playNote(frequency);


% --- Executes on button press in buttonEb.
function buttonEb_Callback(hObject, eventdata, handles)
% hObject    handle to buttonEb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 311.13;
playNote(frequency);


% --- Executes on button press in buttonGb.
function buttonGb_Callback(hObject, eventdata, handles)
% hObject    handle to buttonGb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 369.99; 
playNote(frequency);


% --- Executes on button press in buttonAb.
function buttonAb_Callback(hObject, eventdata, handles)
% hObject    handle to buttonAb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 415.30; 
playNote(frequency);


% --- Executes on button press in buttonBb.
function buttonBb_Callback(hObject, eventdata, handles)
% hObject    handle to buttonBb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
frequency = 466.16; 
playNote(frequency);


% --- Executes on button press in checkboxMetronom.
function checkboxMetronom_Callback(hObject, eventdata, handles)
% hObject    handle to checkboxMetronom (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkboxMetronom
isMetronomeOn = get(hObject, 'Value');

% Get the current metronome speed
bpm = get(handles.sliderMetronom, 'Value');
if bpm <= 0
    bpm = 60; % Default to 60 BPM
    set(handles.sliderMetronom, 'Value', bpm);
    set(handles.textMetronom, 'String', num2str(round(bpm)));
end

% Store metronome settings in handles
handles.isMetronomeOn = isMetronomeOn;
handles.bpm = bpm;

% If metronome is enabled, start it
if isMetronomeOn
    % Create and start metronome timer if it doesn't exist
    if ~isfield(handles, 'metronomeTimer') || ~isvalid(handles.metronomeTimer)
        % Round to millisecond precision to avoid warning
        period = round(60/bpm * 1000) / 1000;
        handles.metronomeTimer = timer('TimerFcn', @playMetronomeClick, ...
                                       'Period', period, ...
                                       'ExecutionMode', 'fixedRate');
        start(handles.metronomeTimer);
    end
else
    % Stop the metronome if it's running
    if isfield(handles, 'metronomeTimer') && isvalid(handles.metronomeTimer)
        stop(handles.metronomeTimer);
    end
end
% Update handles structure
guidata(hObject, handles);

% --- Executes on slider movement.
function sliderMetronom_Callback(hObject, ~, handles)
% hObject    handle to sliderMetronom (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

bpm = get(hObject, 'Value');
set(handles.textMetronom, 'String', num2str(round(bpm)));

% Store BPM in handles
handles.bpm = bpm;
guidata(hObject, handles);

% Update metronome timer if it's running
updateMetronome(handles);



% --- Executes during object creation, after setting all properties.
function sliderMetronom_CreateFcn(hObject, eventdata, handles)
% hObject    handle to sliderMetronom (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called
% Set default slider range



function textMetronom_Callback(hObject, eventdata, handles)
% hObject    handle to textMetronom (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of textMetronom as text
%        str2double(get(hObject,'String')) returns contents of textMetronom as a double
bpmStr = get(hObject, 'String');
bpm = str2double(bpmStr);

% Validate the input
if isnan(bpm) || bpm < 40 || bpm > 208
    % Invalid input, reset to current slider value
    bpm = get(handles.sliderMetronom, 'Value');
    set(hObject, 'String', num2str(round(bpm)));
    return;
end

% Update slider to match the text input
set(handles.sliderMetronom, 'Value', bpm);

% Store BPM in handles
handles.bpm = bpm;
guidata(hObject, handles);

% Update metronome timer if it's running
updateMetronome(handles);

% --- Executes during object creation, after setting all properties.
function textMetronom_CreateFcn(hObject, eventdata, handles)
% hObject    handle to textMetronom (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function playNote(frequency)
    % Map frequency to note name
    handles = guidata(gcf);
    noteNames = containers.Map({261.63, 277.18, 293.66, 311.13, 329.63, 349.23, 369.99, 392.00, 415.30, 440.00, 466.16, 493.88}, ...
                               {'C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B'});
    
    % Update played notes display
    if length(get(handles.playedNotes, 'String')) > 54
        set(handles.playedNotes,'String',''); % Reset the text if too long
    end

    if isKey(noteNames, frequency)
        noteName = noteNames(frequency);
    else
        noteName = sprintf('%.2f Hz', frequency);
    end
    
    if isfield(handles, 'playedNotes')
        currentText = get(handles.playedNotes, 'String');
        if isempty(currentText)
            newText = noteName;
        else
            newText = [currentText ' ' noteName];
        end
        set(handles.playedNotes, 'String', newText);
    end
    
    % Get sound parameters from edit text fields
    % Parse duration with error checking
    durationStr = get(handles.durationText, 'String');
    duration = str2double(durationStr);
    if isnan(duration) || duration <= 0
        duration = 0.5; % Default if invalid
        set(handles.durationText, 'String', '0.5');
    end
    
    % Parse attack time with error checking
    attackStr = get(handles.attacktimeEdit, 'String');
    attackTime = str2double(attackStr);
    if isnan(attackTime) || attackTime < 0
        attackTime = 0.01; % Default if invalid
        set(handles.attacktimeEdit, 'String', '0.01');
    end
    
    % Parse release time with error checking
    releaseStr = get(handles.releasetimeText, 'String');
    releaseTime = str2double(releaseStr);
    if isnan(releaseTime) || releaseTime < 0
        releaseTime = 0.05; % Default if invalid
        set(handles.releasetimeText, 'String', '0.05');
    end
    
    % Generate the sound
    fs = 44100; 
    t = 0:1/fs:duration;
    y = 0.5 * sin(2*pi*frequency*t);
    
    % Calculate sample counts for envelope phases
    attackSamples = round(fs * attackTime);
    releaseSamples = round(fs * releaseTime);
    sustainSamples = length(y) - attackSamples - releaseSamples;
    
    % Handle edge cases
    if sustainSamples < 0
        sustainSamples = 0;
        releaseSamples = length(y) - attackSamples;
        if releaseSamples < 0
            releaseSamples = 0;
            attackSamples = length(y);
        end
    end
    
    % Create envelope segments
    attack = linspace(0, 1, attackSamples);
    sustain = ones(1, sustainSamples);
    release = linspace(1, 0, releaseSamples);
    
    % Combine envelope segments
    envelope = [attack, sustain, release];
    
    % Make sure envelope matches audio length
    if length(envelope) > length(y)
        envelope = envelope(1:length(y));
    elseif length(envelope) < length(y)
        envelope = [envelope, zeros(1, length(y) - length(envelope))];
    end
    
    % Apply envelope to audio
    y = y .* envelope;
    
    % Play the sound
    sound(y, fs);


function playMetronomeClick(~,~)
% Creaza sunet percursiv
fs = 44100; % Sample rate
duration = 0.03; % Durata scurta pentru sunet crisp
    
% Create mix de frecvente
t = 0:1/fs:duration;
    
% Frecvente mari pentru click
click = 0.6 * sin(2*pi*2500*t) + 0.3 * sin(2*pi*4000*t) + 0.2 * sin(2*pi*1000*t); 
% Aplica attack
attack_samples = round(fs * 0.002); % 2 ms attack
decay_samples = length(t) - attack_samples;
    
envelope = [linspace(0, 1, attack_samples), exp(linspace(0, -10, decay_samples))];
    
%Lungime envelopa
if length(envelope) > length(click)
    envelope = envelope(1:length(click));
elseif length(envelope) < length(click)
    envelope = [envelope zeros(1, length(click) - length(envelope))];
end
    
% Anvelopa pentru percusivitate
click = click .* envelope;
    
% Normalizare
click = click / max(abs(click)) * 0.9;
    
%Porneste sunetul
sound(click, fs);    

function updateMetronome(handles)
if isfield(handles, 'metronomeTimer') && isvalid(handles.metronomeTimer) && get(handles.checkboxMetronom, 'Value')
   stop(handles.metronomeTimer);
   % Calculeaza bpm in secunde
   bpm = handles.bpm;
        
   %Limiteaza bpm-ul
   if bpm < 1 
      bpm = 1;
   elseif bpm > 1000  
         bpm = 1000;
   end
        
    %Calculeaza perioada
    period = 60/bpm;
    if period > 2.147e+6
       period = 2.147e+6;  % Set to maximum allowed
    elseif period < 0.001
       period = 0.001;  % Set minimum to 1ms
    end
       % Update si restart
    set(handles.metronomeTimer, 'Period', period);
    start(handles.metronomeTimer);
end

% --- Executes on UI close
function figure1_CloseRequestFcn(hObject, eventdata)
% hObject    handle to figure1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

handles = guidata(hObject);

%Reseteaza metronomul daca exista
if isfield(handles, 'metronomeTimer') && isvalid(handles.metronomeTimer)
    stop(handles.metronomeTimer);
    delete(handles.metronomeTimer);
end

delete(hObject);



function playedNotes_Callback(hObject, eventdata, handles)
% hObject    handle to playedNotes (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of playedNotes as text
%        str2double(get(hObject,'String')) returns contents of playedNotes as a double


% --- Executes during object creation, after setting all properties.
function playedNotes_CreateFcn(hObject, eventdata, handles)
% hObject    handle to playedNotes (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function releasetimeText_Callback(hObject, eventdata, handles)
% hObject    handle to releasetimeText (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of releasetimeText as text
%        str2double(get(hObject,'String')) returns contents of releasetimeText as a double
releaseStr = get(hObject, 'String');
releaseTime = str2double(releaseStr);
    
% Check if input is valid
 if isnan(releaseTime) || releaseTime < 0
    % Reseteaza daca e invalid
    set(hObject, 'String', '0.05');
 elseif releaseTime > 2
    % Maxim 2 secunde
    set(hObject, 'String', '2');
end
    
 % Update handles
guidata(hObject, handles);


% --- Executes during object creation, after setting all properties.
function releasetimeText_CreateFcn(hObject, eventdata, handles)
% hObject    handle to releasetimeText (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function attacktimeEdit_Callback(hObject, eventdata, handles)
% hObject    handle to attacktimeEdit (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of attacktimeEdit as text
%        str2double(get(hObject,'String')) returns contents of attacktimeEdit as a double
    % Validate input
attackStr = get(hObject, 'String');
attackTime = str2double(attackStr);
    
if isnan(attackTime) || attackTime < 0
   % Reseteaza la default
   set(hObject, 'String', '0.01');
elseif attackTime > 0.5
   %attack time 0.5 secunde
   set(hObject, 'String', '0.5');
end
    
 % Update handles
guidata(hObject, handles);

% --- Executes during object creation, after setting all properties.
function attacktimeEdit_CreateFcn(hObject, eventdata, handles)
% hObject    handle to attacktimeEdit (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function durationText_Callback(hObject, eventdata, handles)
% hObject    handle to durationText (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of durationText as text
%        str2double(get(hObject,'String')) returns contents of durationText as a double
    % Validate input
durationStr = get(hObject, 'String');
duration = str2double(durationStr);
    
if isnan(duration) || duration <= 0
   % Reseteaza daca e invalid
    set(hObject, 'String', '0.5');
elseif duration > 5
      % Maxim 5 secunde
    set(hObject, 'String', '5');
end
    
% Update handles
guidata(hObject, handles);


% --- Executes during object creation, after setting all properties.
function durationText_CreateFcn(hObject, eventdata, handles)
% hObject    handle to durationText (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function changeButtonColor(hObject, handles)
    % Seteaz? toate butoanele la alb
buttonHandles = [handles.buttonA, handles.buttonB, handles.buttonC,handles.buttonD, handles.buttonE,handles.buttonF,handles.buttonG]
    
for i = 1:length(buttonHandles)
    set(buttonHandles(i), 'BackgroundColor', [1 1 1]); % Alb
end

% Seteaza butonul apasat la gri
set(hObject, 'BackgroundColor', [0.8 0.8 0.8]); % Gri deschis


% --- Executes on button press in refreshButton.
function refreshButton_Callback(hObject, eventdata, handles)
% hObject    handle to refreshButton (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.playedNotes,'String','');


% --- Executes on button press in durationInfo.
function durationInfo_Callback(hObject, eventdata, handles)
% hObject    handle to durationInfo (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    msgbox({'Durata controleaza cat timp se va auzi nota.', ...
           '', ...
           'Valorile valide sunt între 0.1 și 5 secunde.', ...
           '', ...
           'O durată mai lunga va face ca nota să se auda pentru mai mult timp.', ...
           'O durata prea scurta poate crea sunete percusive.'}, ...
           'Informatii despre Durata', 'help');

% --- Executes on button press in attacktimeInfo.
function attacktimeInfo_Callback(hObject, eventdata, handles)
% hObject    handle to attacktimeInfo (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    msgbox({'Timpul de atac controleaza cat de repede nota ajunge la volumul maxim.', ...
           '', ...
           'Valorile valide sunt între 0 și 0.5 secunde.', ...
           '', ...
           'Un timp de atac mai lung (ex: 0.1-0.5s):', ...
           '• Creează un început mai moale, gradual', ...
           '• Este potrivit pentru sunete de tip pad, strings, orgă', ...
           '', ...
           'Un timp de atac mai scurt (ex: 0.01s):', ...
           '• Creează un început mai percusiv, abrupt', ...
           '• Este potrivit pentru sunete de tip pian, percuție'}, ...
           'Informații despre Timpul de Atac', 'help');

% --- Executes on button press in releasetimeInfo.
function releasetimeInfo_Callback(hObject, eventdata, handles)
% hObject    handle to releasetimeInfo (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
    msgbox({'Timpul de eliberare controlează cât de repede nota dispare după terminarea duratei.', ...
           '', ...
           'Valorile valide sunt între 0 și 2 secunde.', ...
           '', ...
           'Un timp de eliberare mai lung (ex: 0.5-2s):', ...
           '• Creeaza un final mai moale, gradual', ...
           '• Este potrivit pentru sunete de tip string, orga', ... 
           '• Adaugă reverberatie naturala', ...
           '', ...
           'Un timp de eliberare mai scurt (ex: 0.05s):', ...
           '• Creează un final mai abrupt', ...
           '• Este potrivit pentru sunete de tip sintetizator, percutie'}, ...
           'Informatii despre Timpul de Eliberare', 'help');
       
       
function figure1_KeyPressFcn(hObject, eventdata, handles)
    % hObject    handle to figure1 (see GCBO)
    % eventdata  structure with keyboard event data
    % handles    structure with handles and user data (see GUIDATA)

    key = eventdata.Key;

    switch key
        case 'a'
            frequency = 261.63; % Frecvența notei C
            playNote(frequency);
        case 's'
            frequency = 293.66; % Frecvența notei D
            playNote(frequency);
        case 'd'
            frequency = 329.63; % Frecvența notei E
            playNote(frequency);
        case 'f'
            frequency = 349.23; % Frecvența notei F
            playNote(frequency);
        case 'g'
            frequency = 392.00; % Frecvența notei G
            playNote(frequency);
        case 'h'
            frequency = 440.00; % Frecvența notei A
            playNote(frequency);
        case 'j'
            frequency = 493.88; % Frecvența notei B
            playNote(frequency);
        case 'w'
            frequency = 277.18; % Frecvența notei Db
            playNote(frequency);
        case 'e'
            frequency = 311.13; % Frecvența notei Eb
            playNote(frequency);
        case 'r'
            frequency = 369.99; % Frecvența notei Gb
            playNote(frequency);
        case 't'
            frequency = 415.30; % Frecvența notei Ab
            playNote(frequency);
        case 'y'
            frequency = 466.16; % Frecvența notei Bb
            playNote(frequency);
    end


% --- Executes on button press in defaultButton.
function defaultButton_Callback(hObject, eventdata, handles)
% hObject    handle to defaultButton (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% Set default values
set(handles.durationText, 'String', '0.5');
set(handles.attacktimeEdit, 'String', '0.01');  
set(handles.releasetimeText, 'String', '0.7');

% Update handles structure
guidata(hObject, handles);
