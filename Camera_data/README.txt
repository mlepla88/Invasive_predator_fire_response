README.txt
==========

Dataset:      Camera-trap detections of red foxes and feral cats before and after
              prescribed burns, Great Otway National Park, Victoria, Australia
Publication:  Le Pla, M. et al. Red foxes and feral cats show strong but
              transient attraction to burn scars. Ecological Applications.
Contact:      Mark Le Pla [mark.lepla@hotmail.com]
Licence:      CC BY 4.0


OVERVIEW
--------
Camera traps were deployed at 257 stations in 9 survey blocks (Carlisle blocks
CH2-CH9; Hargreaves block HG1) once before (Pre_fire) and once after (Post_fire)
a prescribed burn in each block, 2021-2023. The detection files list independent
detections of red fox (Vulpes vulpes) and feral cat (Felis catus). Images of the
same species at the same station were treated as independent if separated by
at least 10 minutes. The metadata files describe every station and its survey
effort. Stations with no fox or cat detections appear only in the metadata files
(i.e., zero detections). Detection and metadata files join on Station.


FILES
-----
Camdata_total_prefire.csv            48 independent detections, pre-fire surveys.
Camdata_total_postfire.csv           166 independent detections, post-fire surveys.
Camdata_total_prefire_metadata.csv   One row per station (257), pre-fire surveys.
Camdata_total_postfire_metadata.csv  One row per station (257), post-fire surveys.

The two detection files share one structure; the two metadata files share
another and differ only in Fire, Deployed, Retrieved and Survey_days.


GENERAL CONVENTIONS
-------------------
- Dates are d/mm/yyyy; times are 24-h local time (AEST, UTC+10).
- Distances and coordinates are in metres.
- Coordinate reference system: GDA94 / MGA zone 54, EPSG:28354.
- No missing values; no cells are blank or coded NA.


COLUMNS: DETECTION FILES (Camdata_total_prefire.csv, Camdata_total_postfire.csv)
---------------------------------------------------------------------------------
Column                         Type          Description
(first column, no header)      integer       Row index from the original image-tag
                                             export. No analytical meaning.
Block                          categorical   Survey block: CH2-CH9 = Carlisle blocks
                                             2-9; HG1 = Hargreaves block 1.
Station                        categorical   Camera station ID (CH5 stations use the
                                             prefix PF). Links to metadata files.
Species                        categorical   Fox = red fox; Feral_cat = feral cat.
DateTimeOriginal               date-time     Date and time (d/mm/yyyy H:MM) of the first
                                             image in the detection, from camera EXIF.
Date                           date          Date of detection (d/mm/yyyy).
Time                           time          Time of detection (H:MM:SS).
delta.time.secs                numeric (s)   Time since the previous detection of the
                                             same species at the same station. 0 = first
                                             detection at that station in the survey.
delta.time.mins                numeric (min) As above, in minutes (1 d.p.).
delta.time.hours               numeric (h)   As above, in hours (1 d.p.).
delta.time.days                numeric (d)   As above, in days (1 d.p.).
Directory                      text          Folder path of the source image on the
                                             original storage drive. Provenance only;
                                             images are not included in this deposit.
FileName                       text          File name of the first image in the
                                             detection.
MakerNotes.AmbientTemperature  text          Ambient temperature recorded by the camera
                                             at trigger, in deg C, stored as "<value> C"
                                             (e.g., "8 C").
metadata_Species               categorical   All species tags on the image; "_&_"
                                             separates species in the same image (e.g.,
                                             Fox_&_Antechinus_spp; Antechinus_spp =
                                             Antechinus spp.). Only the species in
                                             Species was analysed.
n_images                       integer       Number of images in the detection event.
HierarchicalSubject            text          Raw keyword string from the image-tagging
                                             software (e.g., "Species|Fox"). Duplicates
                                             metadata_Species.


COLUMNS: METADATA FILES (Camdata_total_prefire_metadata.csv,
                         Camdata_total_postfire_metadata.csv)
--------------------------------------------------------------
Column        Type          Description
Block         categorical   Survey block (as above).
Station       categorical   Camera station ID (as above).
POINT_X       numeric (m)   Station easting (CRS above).
POINT_Y       numeric (m)   Station northing (CRS above).
Fire          categorical   Survey period relative to the block's prescribed burn:
                            Pre_fire or Post_fire.
Deployed      date          Camera deployment date (d/mm/yyyy).
Retrieved     date          Camera retrieval date (d/mm/yyyy).
Year          integer       Calendar year of the survey.
Survey_days   integer (d)   Days between Deployed and Retrieved (survey effort).
Burn          categorical   Whether the station lies inside the burn scar: Burnt or
                            Unburnt. Same value in both periods (pre-fire rows give
                            the station's later burn status).
Burn_det      integer code  Numeric version of Burn: 1 = Unburnt, 2 = Burnt.
Burn_2        categorical   Burnt; Unburnt_edge = unburnt station [within 100 m of the
                            burn edge]; Unburnt = all other unburnt stations.


