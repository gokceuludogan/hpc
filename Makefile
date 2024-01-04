users:
	git pull 
	ansible-playbook ansible/playbooks/manage_users.yml -i ansible/inventories/prod1/inventory
	ansible-playbook ansible/playbooks/manage_accounts.yml -i ansible/inventories/prod1/inventory
