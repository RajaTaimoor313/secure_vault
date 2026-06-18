current_master_password = None
current_salt = None


def create_session(
    master_password,
    salt
):
    global current_master_password
    global current_salt

    current_master_password = master_password
    current_salt = salt


def get_session():

    return {
        "master_password": current_master_password,
        "salt": current_salt
    }


def clear_session():

    global current_master_password
    global current_salt

    current_master_password = None
    current_salt = None