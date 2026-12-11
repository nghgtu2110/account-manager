function AccountTable({ accounts, onEdit, onDelete }) {
    return (
      <div className="table-wrapper">
        <table className="account-table">
          <thead>
            <tr>
              <th>STT</th>
              <th>Username</th>
              <th>Email</th>
              <th>Role</th>
              <th>Group</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            {accounts.length === 0 ? (
              <tr>
                <td colSpan="6" className="empty-row">
                  No accounts found
                </td>
              </tr>
            ) : (
              accounts.map((account, index) => (
                <tr key={account.id}>
                  <td>{index + 1}</td>
                  <td>{account.username}</td>
                  <td>{account.email}</td>
                  <td>{account.role}</td>
                  <td>{account.group}</td>
                  <td className="actions">
                    <button
                      className="btn-edit"
                      onClick={() => onEdit(account)}
                    >
                      Edit
                    </button>
                    <button
                      className="btn-delete"
                      onClick={() => onDelete(account.id)}
                    >
                      Delete
                    </button>
                  </td>
                </tr>
              ))
            )}
          </tbody>
        </table>
      </div>
    );
  }
  
  export default AccountTable;