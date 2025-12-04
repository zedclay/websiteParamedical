# Research & Data Collection Guide

## Overview
This guide outlines the research process for collecting real institute data to replace placeholder content.

## Research Checklist

### 1. Official Sources
- [ ] Institut Paramédical Sidi Bel Abbès official website
- [ ] University of Sidi Bel Abbès official pages
- [ ] Ministry of Higher Education pages
- [ ] Official announcements and press releases

### 2. Social Media & Online Presence
- [ ] Facebook official page
- [ ] Instagram account
- [ ] LinkedIn page
- [ ] YouTube channel (if exists)

### 3. Data to Extract

#### Filières (Programs)
- [ ] Complete list with official names (FR/AR)
- [ ] Descriptions
- [ ] Duration
- [ ] Requirements
- [ ] Career prospects

#### Spécialités (Specializations)
- [ ] List under each filière
- [ ] Descriptions
- [ ] Duration
- [ ] Associated établissements

#### Établissements (Establishments)
- [ ] Names and addresses
- [ ] Contact information
- [ ] Associated spécialités

#### Modules (Courses)
- [ ] Course codes
- [ ] Titles (FR/AR)
- [ ] Descriptions
- [ ] Credits/hours
- [ ] Prerequisites

#### Contact Information
- [ ] Official address
- [ ] Phone numbers
- [ ] Email addresses
- [ ] Office hours

#### Images
- [ ] Institute logo
- [ ] Campus photos
- [ ] Building photos
- [ ] Medical equipment photos
- [ ] Student life photos

### 4. Content to Extract
- [ ] Mission statement (FR/AR)
- [ ] Vision statement (FR/AR)
- [ ] History and milestones
- [ ] Achievements and accreditations
- [ ] Faculty information (if public)
- [ ] Academic calendar

## Data Collection Process

1. **Web Scraping** (if allowed by robots.txt)
   - Use tools like Scrapy, BeautifulSoup, or manual collection
   - Respect rate limits
   - Save source URLs

2. **Manual Collection**
   - Visit official websites
   - Download PDFs and documents
   - Take screenshots for reference
   - Note publication dates

3. **Data Organization**
   - Create CSV files with source URLs
   - Organize images in folders
   - Document crawl dates
   - Flag content needing verification

## CSV Format for Sources

```csv
Source URL,Crawl Date,Data Type,Data Extracted,Notes,Verification Status
https://example.com,2025-12-04,Filières,"List of programs",Complete,Verified
```

## Implementation Steps

1. Research and collect data
2. Update seeders with real data
3. Replace placeholder images
4. Update About page content
5. Verify all information
6. Update source_citations.csv

## Notes

- Always respect copyright and terms of use
- Only use publicly available information
- Document all sources
- Flag any content requiring permission
- Verify information with official sources when possible

