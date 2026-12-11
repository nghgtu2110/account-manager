import { useState } from 'react';
import Sidebar from './components/Sidebar';
import Header from './components/Header';
import AccountTable from './components/AccountTable';

function App() {
  const [activeMenu, setActiveMenu] = useState('account');

  // Sample data matching the screenshot
  const [accounts, setAccounts] = useState([
    {
      id: 1,
      username: 'john_doe',
      email: 'john@example.com',
      role: 'Admin',
      group: '2',
    },
  ]);

  const [searchTerm, setSearchTerm] = useState('');

  const filteredAccounts = accounts.filter(
    (acc) =>
      acc.username.toLowerCase().includes(searchTerm.toLowerCase()) ||
      acc.email.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const handleDelete = (id) => {
    if (window.confirm('Are you sure you want to delete this account?')) {
      setAccounts(accounts.filter((acc) => acc.id !== id));
    }
  };

  const handleEdit = (account) => {
    alert(`Edit account: ${account.username}`);
    // You can open a modal here later
  };

  return (
    <div className="app-container">
      <Sidebar activeMenu={activeMenu} setActiveMenu={setActiveMenu} />
      
      <div className="main-content">
        <Header title="Group Management System" />
        
        <div className="content-area">
          {activeMenu === 'account' && (
            <>
              <div className="toolbar">
                <button className="btn-create">Create Account</button>
                <input
                  type="text"
                  placeholder="Search accounts..."
                  className="search-input"
                  value={searchTerm}
                  onChange={(e) => setSearchTerm(e.target.value)}
                />
              </div>

              <AccountTable
                accounts={filteredAccounts}
                onEdit={handleEdit}
                onDelete={handleDelete}
              />
            </>
          )}

          {activeMenu === 'home' && (
            <div className="placeholder">
              <h2>Home</h2>
              <p>Welcome to the Group Management System</p>
            </div>
          )}

          {activeMenu === 'group' && (
            <div className="placeholder">
              <h2>Group Management</h2>
              <p>Group management page (coming soon)</p>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}

export default App;