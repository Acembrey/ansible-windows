# ansible-windows
- ansible-core 2.16 wheelhouse for windows server functionality using kerberos
- needed an offline solution
- RHEL 8
- Remove ansible from requirements once on target

# Pre-Reqs
`dnf install python3.12 python3.12-devel gcc krb5-devel krb5-workstation`

# Test
1. `python3.12 -m venv test-env # or just use the existing .venv`
2. `source test-env/bin/activate`
3. `python3.12 -m pip install --no-index --find-links=/path/to/wheelhouse -r /path/to/requirements.txt`
4. `python -m pip list`

# Install
1. `python3.12 -m pip install --no-index --find-links=/path/to/wheelhouse -r /path/to/requirements.txt`
2. `python -m pip list`
