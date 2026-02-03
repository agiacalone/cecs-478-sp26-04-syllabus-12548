#!/bin/bash

# Define the output file names
COURSE=478
TYEAR=2026
TSEM=SP
CLASS=04
SECTION=12548
NAME=Giacalone_Anthony

# Generate output files
pandoc README.md -o cecs-$COURSE-$TYEAR-$TSEM-$CLASS-syllabus-$SECTION.html --from markdown
pandoc README.md --template eisvogel -V linkcolor=blue -V header-includes:'\usepackage[export]{adjustbox} \let\includegraphicsbak\includegraphics \renewcommand*{\includegraphics}[2][]{\includegraphicsbak[frame,#1]{#2}}' -o CECS_$COURSE\_$CLASS\_$TYEAR\_$TSEM\_$NAME.pdf
