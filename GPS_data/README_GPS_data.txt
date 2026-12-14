README_GPS_data.txt
===================

Dataset:      Processed GPS tracking data for feral cats and red foxes before and
              after prescribed burns, Great Otway National Park, Victoria, Australia
Publication:  Le Pla, M. et al. [YEAR]. Red foxes and feral cats show strong but
              transient attraction to burn scars in a replicated prescribed burn
              experiment. Ecological Applications. [DOI]
Contact:      Mark Le Pla [mark.lepla@hotmail.com]
Licence:      CC BY 4.0
Raw data:     Movebank Study IDs 9257692971 and 9257722039


OVERVIEW
--------
Feral cats and red foxes were fitted with Litetrack 140 GPS collars (Lotek)
programmed to record one fix per hour, 2022-2023. Each file holds the cleaned
track of one animal. Fixes removed during cleaning (e.g., outliers) are absent;
column X keeps each remaining fix's original number. Each fix carries its
activity state from a three-state hidden Markov model (HMM) fitted to step
lengths and turning angles in R package momentuHMM / moveHMM. Fixes classed as "inactive" (resting) were removed
before estimating home ranges and resource selection (see manuscript and
Appendix S1).


FILES
-----
<ID>_HMM_bursted.csv   One file per collared animal, where <ID> is the animal's
                       name (e.g., Aerys_HMM_bursted.csv). One row per GPS fix.
                       All files share the structure below.
                       Files: [list, e.g., Aegon, Aerys, Cruella, ...]


GENERAL CONVENTIONS
-------------------
- Local date-times are d/mm/yyyy H:MM, AEST (UTC+10). FIX_date/FIX_time are UTC.
- Longitude/latitude: WGS84 (EPSG:4326), decimal degrees.
- East/North: [GDA94 / MGA zone 54, EPSG:28354], metres.
- Blank cells = no value (see angle and Weeks).
- Several columns are duplicates produced during processing; they are marked
  "Duplicate of ..." below and contain identical values.


COLUMNS
-------
Column              Type          Description
(first, no header)  integer       Row number.
ID                  categorical   Animal name.
step                numeric (m)   Step length: distance from this fix to the next.
angle               numeric (rad) Turning angle at this fix (-pi to pi). Blank at
                                  the first fix of a burst.
X                   integer       Original fix number in the raw collar download.
timestamp           date-time     Fix date and time (local).
longitude           numeric (deg) Fix longitude.
latitude            numeric (deg) Fix latitude.
t                   integer (s)   Fix time as Unix time (seconds since
                                  1970-01-01 00:00 UTC).
z                   numeric (m)   GPS altitude.
VDOP                numeric       Duplicate of HDOP (used as vertical DOP in ctmm).
timestamp.1         date-time     Duplicate of timestamp.
location.long       numeric (deg) Duplicate of longitude.
location.lat        numeric (deg) Duplicate of latitude.
OBJECTID            integer       Duplicate of X.
Index               integer       Duplicate of X.
Sats                text          Satellites [used/visible] for the fix, recorded
                                  as "a/b"; converted to date-like text by Excel
                                  (e.g., "8-Aug" = 8/8).
RTC_date            date          Collar clock date (UTC). Unreliable; not used.
RTC_time            time          Collar clock time (UTC; H:MM:SS).
FIX_date            date          GPS fix date (UTC).
FIX_time            time          GPS fix time (UTC; H:MM:SS).
date                date-time     Duplicate of timestamp.
Month               integer       Month relative to the animal's first fix in
                                  burnt or unburnt-edge habitat after ignition:
                                  <= 0 = before, 1, 2, ... = months after.
Month_2             integer       Analysis period for the iRSFs: 1 = pre-burn
                                  (Month <= 0); 2, 3, ... = post-burn months 1, 2,
                                  ... Matches Month in Predator_IRSF_estimates.csv.
Weeks               integer       Weeks since first encountering the burn. Blank
                                  before the burn.
Delta_s_            numeric (s)   Collar output "Delta(s)": [offset between collar
                                  clock and GPS time].
Latitude            numeric (deg) Duplicate of latitude.
Longitude           numeric (deg) Duplicate of longitude.
Altitude            numeric (m)   Duplicate of z.
HDOP.1              numeric       Duplicate of HDOP.
eRes                numeric       Collar output "eRes": [fix residual error].
Voltage_V_          numeric (V)   Collar battery voltage.
East                numeric (m)   Fix easting.
North               numeric (m)   Fix northing.
time                date-time     Duplicate of timestamp.
coords.x1           numeric (m)   Duplicate of East.
coords.x2           numeric (m)   Duplicate of North.
id                  categorical   Duplicate of ID.
Status              categorical   Collar fix status. All retained fixes = "Valid".
VAR.z               numeric (m2)  Vertical location error variance (VDOP^2 x
                                  vertical UERE^2), used by ctmm.
ID_old              categorical   Duplicate of ID.
x                   numeric (m)   Duplicate of East.
y                   numeric (m)   Duplicate of North.
HDOP                numeric       Horizontal dilution of precision (unitless).
Temperature         numeric (C)   Collar temperature, degrees Celsius.
VAR.xy              numeric (m2)  Horizontal location error variance (HDOP^2 x
                                  horizontal UERE^2), used by ctmm. [UERE estimated
                                  from calibration data; Appendix S1.]
coded               integer       Most likely HMM state: 1 = inactive,
                                  2 = active_low, 3 = active_high.
inactive            numeric       Probability (0-1) the fix is in the inactive state.
active_low          numeric       Probability (0-1) of the low-activity state.
active_high         numeric       Probability (0-1) of the high-activity state.
                                  The three probabilities sum to 1.
state               categorical   inactive (coded = 1) or active (coded = 2 or 3).
                                  Inactive fixes were excluded from home range and
                                  iRSF analyses.


DATA SOURCES
------------
Files were derived from the raw GPS data on Movebank (Study IDs 9257692971 and
9257722039) by removing outliers, adding location error variances
and fitting HMMs, as described in the manuscript and Appendix S1.
