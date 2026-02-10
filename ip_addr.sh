#!/bin/bash
cidr=`ip -0 -4 addr | grep wl | grep inet | cut -d / -f 2 | cut -d " " -f 1`

if [[ -z $cidr ]];
then
	cidr=ip -0 -4 addr | grep et | grep inet | cut -d / -f 2 | cut -d " " -f 1
fi


if [[ -z $cidr ]];
then
	echo "Host not connected to a network"
	exit 1
fi



case "$cidr" in
  0)  mask="0.0.0.0" ;;
  1)  mask="128.0.0.0" ;;
  2)  mask="192.0.0.0" ;;
  3)  mask="224.0.0.0" ;;
  4)  mask="240.0.0.0" ;;
  5)  mask="248.0.0.0" ;;
  6)  mask="252.0.0.0" ;;
  7)  mask="254.0.0.0" ;;
  8)  mask="255.0.0.0" ;;
  9)  mask="255.128.0.0" ;;
  10) mask="255.192.0.0" ;;
  11) mask="255.224.0.0" ;;
  12) mask="255.240.0.0" ;;
  13) mask="255.248.0.0" ;;
  14) mask="255.252.0.0" ;;
  15) mask="255.254.0.0" ;;
  16) mask="255.255.0.0" ;;
  17) mask="255.255.128.0" ;;
  18) mask="255.255.192.0" ;;
  19) mask="255.255.224.0" ;;
  20) mask="255.255.240.0" ;;
  21) mask="255.255.248.0" ;;
  22) mask="255.255.252.0" ;;
  23) mask="255.255.254.0" ;;
  24) mask="255.255.255.0" ;;
  25) mask="255.255.255.128" ;;
  26) mask="255.255.255.192" ;;
  27) mask="255.255.255.224" ;;
  28) mask="255.255.255.240" ;;
  29) mask="255.255.255.248" ;;
  30) mask="255.255.255.252" ;;
  31) mask="255.255.255.254" ;;
  32) mask="255.255.255.255" ;;
  *)
    echo "Invalid CIDR: $cidr"
    exit 1
    ;;
esac



route=`ip route | grep default | grep wl`
if [[ -z $route ]];  # if host connected to ethernet
  then  
    route=`ip route | grep default | grep e`
fi

if [[ -z $route ]];  
  then  
    echo "Host is not connected to a network"
    exit 1
fi

gateway=$(echo "$route" | awk '{print $3}')
ip=$(echo "$route" | awk '{print $9}')
echo "Default Gateway := $gateway"
echo "IP Address := $ip"
echo "Subnet Mask := $mask"
