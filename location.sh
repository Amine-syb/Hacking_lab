#!/bin/bash

mkdir -p Captures Reports Other



for filename in *;	
do
	if [[ "$filename" == "*.cap" ]] || [[ "$filename" == "*.pcap" ]]; then
	       
		echo "moving files to Captures..."
		sleep 1
		
		mv "$filename" Captures/
	       	
       elif [[ "$filename" == "*.csv" ]] || [[ "$filename" == "*.txt" ]]; then
               echo "moving files to Reports.."
	       sleep 1
	       mv "$filename" Reports/


       else
               echo "moving files to Others..."
	       sleep 1
	       mv "$filename" Others/
	     
	fi
done

echo "LAB CLEANED UP, AMINE"
