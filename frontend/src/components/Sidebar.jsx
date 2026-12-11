function Sidebar({ activeMenu, setActiveMenu }) {
    const menuItems = [
      { id: 'home', label: 'Home' },
      { id: 'account', label: 'Account' },
      { id: 'group', label: 'Group Management' },
    ];
  
    return (
      <aside className="sidebar">
        <nav>
          {menuItems.map((item) => (
            <button
              key={item.id}
              className={`menu-item ${activeMenu === item.id ? 'active' : ''}`}
              onClick={() => setActiveMenu(item.id)}
            >
              {item.label}
            </button>
          ))}
        </nav>
      </aside>
    );
  }
  
  export default Sidebar;