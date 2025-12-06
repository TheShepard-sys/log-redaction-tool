# Log Redaction Tool

A simple Bash-based tool for removing sensitive information from log files.

## What It Redacts
- Email addresses  
- Phone numbers (UK-like formats)  
- IPv4 addresses  
- Credit card numbers  
- UUID-style API keys  

## Usage

Run the script and pass a log file:

./redact.sh sample_input/test.log

Output is saved automatically to:

redacted_output/test.log

## Example Input
User email: john.doe@example.com
Phone: 07981234567
IP: 192.168.1.20
Credit card: 4242 4321 4555 4000
API_KEY: 757f6a03-ae6b-4394-b753-9d662e4b025d


## Example Output
User email: [REDACTED_EMAIL]
Phone: [REDACTED_PHONE]
IP: [REDACTED_IP]
Credit card: [REDACTED_CREDIT_CARD]
API_KEY: [REDACTED_API_KEY]

## License
This project is licensed under the MIT License.

