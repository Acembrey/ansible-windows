# ansible-windows
- ansible-core 2.16 wheelhouse for windows server functionality using kerberos
- needed an offline solution

# Pre-Reqs
python3.12 python3.12-devel gcc krb5-devel krb5-workstation

# Test
python3.12 -m venv test-env # or just use the existing .venv
source test-env/bin/activate
python3.12 -m pip install --no-index --find-links=/path/to/wheelhouse -r /path/to/requirements.txt
python -m pip list

# Install
python3.12 -m pip install --no-index --find-links=/path/to/wheelhouse -r /path/to/requirements.txt
python -m pip list
