        </main>
    </div>
</div>

<script>
function toggleSidebar() {
    var sidebar = document.getElementById('sidebar');
    if (sidebar) {
        sidebar.classList.toggle('open');
    }
}

document.addEventListener('click', function (e) {
    var sidebar = document.getElementById('sidebar');
    if (!sidebar || !sidebar.classList.contains('open')) {
        return;
    }
    if (!sidebar.contains(e.target) && !e.target.closest('.menu-btn')) {
        sidebar.classList.remove('open');
    }
});
</script>
</body>
</html>
