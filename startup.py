import socket


def check_internet():
    try:
        # connect to the host -- tells us if the host is actually
        # reachable
        socket.create_connection(("1.1.1.1", 53))
        print("Connected")
        return True
    except OSError:
        print("Not Conencted")
    return False

if __name__ == '__main__':
    check_internet()