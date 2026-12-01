#!/bin/sh
#SBATCH --job-name=flow_indexer
#SBATCH --output=./output_query/query_cic2017_flows_%j.out
#SBATCH --error=./output_query/query_cic2017_flows_%j.err
#SBATCH --time=48:00:00
#SBATCH --partition=ingnormal
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1

DATASET_DIR="/lustre/home/frvitale/pm_vitale/datasets/cic2017"
DIR_INDEX="$DATASET_DIR/mapping_flow_packet"
APP_DIR="/lustre/home/frvitale/pm_vitale/scripts"
DIR_PCAPS="$DATASET_DIR/pcaps"

echo "Running query_flows.sbatch on $(hostname) at $(date)"
[ -f flow_process.sif ] || apptainer build flow_process.sif docker-archive://flow_process.tar


apptainer exec \
    --bind "$DIR_PCAPS":/data/pcap:ro \
    --bind "$DIR_INDEX":/mapping_flow_packet \
    --bind "$APP_DIR":/app \
    flow_process.sif \
    python3 -u /app/query_flows.py
