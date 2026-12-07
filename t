<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Flashcards — изучение иностранных слов</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        :root {
            --primary: #4a6fa5;
            --primary-dark: #3a5a8c;
            --primary-light: #e8f0fe;
            --success: #2e7d32;
            --success-light: #e8f5e9;
            --danger: #c62828;
            --danger-light: #ffebee;
            --warning: #f57c00;
            --warning-light: #fff3e0;
            --border: #d0d7de;
            --bg: #f6f8fa;
            --card-bg: #ffffff;
            --text: #1f2328;
            --text-muted: #656d76;
            --shadow: 0 1px 3px rgba(0, 0, 0, 0.08);
            --radius: 10px;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            background: var(--bg);
            color: var(--text);
            line-height: 1.5;
            min-height: 100vh;
        }

        .app { max-width: 1100px; margin: 0 auto; padding: 16px; }

        .app-header {
            display: flex; align-items: center; justify-content: space-between;
            flex-wrap: wrap; gap: 12px; margin-bottom: 20px; padding: 12px 0;
        }
        .app-header h1 {
            font-size: 1.5rem; color: var(--primary);
            display: flex; align-items: center; gap: 8px;
        }
        .app-header h1::before { content: '📚'; }
        .header-actions { display: flex; gap: 8px; flex-wrap: wrap; }

        .btn {
            display: inline-flex; align-items: center; justify-content: center; gap: 6px;
            padding: 8px 14px; border: 1px solid var(--border); border-radius: 8px;
            background: var(--card-bg); color: var(--text); font-size: 0.9rem; font-weight: 500;
            cursor: pointer; transition: all 0.15s; white-space: nowrap; font-family: inherit;
        }
        .btn:hover { background: #f0f2f5; border-color: #b0b8c1; }
        .btn:active { transform: scale(0.97); }
        .btn-primary { background: var(--primary); border-color: var(--primary); color: #fff; }
        .btn-primary:hover { background: var(--primary-dark); border-color: var(--primary-dark); }
        .btn-success { background: var(--success); border-color: var(--success); color: #fff; }
        .btn-success:hover { background: #1e5e22; }
        .btn-danger { background: var(--danger); border-color: var(--danger); color: #fff; }
        .btn-danger:hover { background: #a01e1e; }
        .btn-sm { padding: 5px 10px; font-size: 0.8rem; }
        .btn:disabled { opacity: 0.5; cursor: not-allowed; transform: none; }

        .nav-tabs {
            display: flex; gap: 4px; background: var(--card-bg); border: 1px solid var(--border);
            border-radius: var(--radius); padding: 4px; margin-bottom: 20px;
            overflow-x: auto; box-shadow: var(--shadow);
        }
        .nav-tab {
            padding: 10px 18px; border: none; background: transparent; border-radius: 8px;
            cursor: pointer; font-size: 0.9rem; font-weight: 500; color: var(--text-muted);
            transition: all 0.15s; white-space: nowrap; font-family: inherit;
        }
        .nav-tab:hover { background: #f0f2f5; color: var(--text); }
        .nav-tab.active { background: var(--primary); color: #fff; }

        .panel { display: none; }
        .panel.active { display: block; }

        .toolbar {
            display: flex; gap: 10px; flex-wrap: wrap; align-items: center; margin-bottom: 16px;
        }
        .toolbar .search-input {
            flex: 1; min-width: 200px; padding: 9px 14px; border: 1px solid var(--border);
            border-radius: 8px; font-size: 0.9rem; font-family: inherit; background: var(--card-bg);
        }
        .toolbar .search-input:focus {
            outline: none; border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(74, 111, 165, 0.15);
        }
        .tag-filter-select {
            padding: 9px 14px; border: 1px solid var(--border); border-radius: 8px;
            font-size: 0.9rem; font-family: inherit; background: var(--card-bg); cursor: pointer;
        }

        .cards-table-wrap {
            background: var(--card-bg); border: 1px solid var(--border);
            border-radius: var(--radius); overflow: hidden; box-shadow: var(--shadow);
        }
        .cards-table { width: 100%; border-collapse: collapse; font-size: 0.9rem; }
        .cards-table th {
            background: #f6f8fa; padding: 10px 12px; text-align: left; font-weight: 600;
            font-size: 0.8rem; text-transform: uppercase; letter-spacing: 0.03em;
            color: var(--text-muted); border-bottom: 1px solid var(--border); white-space: nowrap;
        }
        .cards-table td {
            padding: 10px 12px; border-bottom: 1px solid #eef0f2; vertical-align: middle;
        }
        .cards-table tr:last-child td { border-bottom: none; }
        .cards-table tr:hover td { background: #fafbfc; }
        .cards-table .word-cell { font-weight: 600; color: var(--primary-dark); }

        .tag-badge {
            display: inline-block; padding: 2px 8px; border-radius: 20px;
            background: var(--primary-light); color: var(--primary-dark);
            font-size: 0.75rem; font-weight: 500; margin: 1px 2px;
        }
        .progress-badge {
            display: inline-flex; align-items: center; gap: 4px;
            font-size: 0.8rem; color: var(--text-muted);
        }
        .progress-dot { width: 8px; height: 8px; border-radius: 50%; background: var(--border); }
        .progress-dot.level-1 { background: #ffb74d; }
        .progress-dot.level-2 { background: #81c784; }
        .progress-dot.level-3 { background: #4caf50; }
        .progress-dot.level-4 { background: #2e7d32; }

        .actions-cell { display: flex; gap: 4px; flex-wrap: wrap; }

        .empty-state { text-align: center; padding: 60px 20px; color: var(--text-muted); }
        .empty-state .emoji { font-size: 3rem; display: block; margin-bottom: 12px; }

        .modal-overlay {
            display: none; position: fixed; inset: 0; background: rgba(0, 0, 0, 0.4);
            z-index: 1000; align-items: center; justify-content: center; padding: 20px;
        }
        .modal-overlay.open { display: flex; }
        .modal {
            background: var(--card-bg); border-radius: 14px; padding: 24px;
            max-width: 520px; width: 100%; max-height: 90vh; overflow-y: auto;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.2);
        }
        .modal h2 { font-size: 1.2rem; margin-bottom: 16px; color: var(--text); }

        .form-group { margin-bottom: 14px; }
        .form-group label {
            display: block; font-size: 0.85rem; font-weight: 600;
            margin-bottom: 4px; color: var(--text);
        }
        .form-group label .required { color: var(--danger); }
        .form-group input, .form-group textarea, .form-group select {
            width: 100%; padding: 9px 12px; border: 1px solid var(--border);
            border-radius: 8px; font-size: 0.9rem; font-family: inherit;
            background: var(--card-bg); color: var(--text);
        }
        .form-group input:focus, .form-group textarea:focus, .form-group select:focus {
            outline: none; border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(74, 111, 165, 0.15);
        }
        .form-group input.error { border-color: var(--danger); }
        .form-group .hint { font-size: 0.75rem; color: var(--text-muted); margin-top: 3px; }
        .form-group .error-text {
            font-size: 0.75rem; color: var(--danger); margin-top: 3px; display: none;
        }

        .modal-actions {
            display: flex; gap: 8px; justify-content: flex-end; margin-top: 20px;
        }

        .tag-input-wrap {
            display: flex; gap: 6px; flex-wrap: wrap; padding: 6px 8px;
            border: 1px solid var(--border); border-radius: 8px; background: var(--card-bg);
            min-height: 40px; align-items: center;
        }
        .tag-input-wrap:focus-within {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(74, 111, 165, 0.15);
        }
        .tag-input-wrap .tag-chip {
            display: inline-flex; align-items: center; gap: 4px;
            padding: 2px 8px; border-radius: 20px; background: var(--primary-light);
            color: var(--primary-dark); font-size: 0.8rem;
        }
        .tag-input-wrap .tag-chip button {
            background: none; border: none; cursor: pointer; color: var(--primary-dark);
            font-size: 0.9rem; padding: 0; line-height: 1;
        }
        .tag-input-wrap input {
            border: none; outline: none; flex: 1; min-width: 100px;
            padding: 2px 4px; font-size: 0.85rem; font-family: inherit; background: transparent;
        }

        .study-container { max-width: 620px; margin: 0 auto; }
        .study-setup {
            background: var(--card-bg); border: 1px solid var(--border);
            border-radius: var(--radius); padding: 24px; box-shadow: var(--shadow);
        }
        .study-setup h2 {
            font-size: 1.15rem; margin-bottom: 16px;
            display: flex; align-items: center; gap: 8px;
        }
        .study-setup h2::before { content: '🎯'; }
        .study-options { display: flex; flex-direction: column; gap: 14px; margin-bottom: 20px; }
        .study-option { display: flex; align-items: center; gap: 10px; }
        .study-option label { font-size: 0.9rem; font-weight: 500; min-width: 140px; }
        .study-option select, .study-option input {
            padding: 8px 12px; border: 1px solid var(--border); border-radius: 8px;
            font-size: 0.9rem; font-family: inherit; background: var(--card-bg);
            flex: 1; max-width: 280px;
        }
        .study-info {
            font-size: 0.85rem; color: var(--text-muted); margin-bottom: 16px;
            padding: 10px 14px; background: var(--primary-light); border-radius: 8px;
        }

        .session-header {
            display: flex; align-items: center; justify-content: space-between;
            margin-bottom: 16px; gap: 12px;
        }
        .session-progress {
            flex: 1; height: 10px; background: #e8ecef;
            border-radius: 10px; overflow: hidden;
        }
        .session-progress-bar {
            height: 100%; background: var(--primary);
            border-radius: 10px; transition: width 0.3s;
        }
        .session-counter {
            font-size: 0.85rem; font-weight: 600; color: var(--text-muted); white-space: nowrap;
        }

        .flashcard {
            background: var(--card-bg); border: 1px solid var(--border); border-radius: 16px;
            padding: 40px 24px; text-align: center; min-height: 240px;
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06); margin-bottom: 16px; position: relative;
        }
        .flashcard .card-tags {
            position: absolute; top: 12px; left: 12px;
            display: flex; gap: 4px; flex-wrap: wrap;
        }
        .flashcard .card-word {
            font-size: 2rem; font-weight: 700; color: var(--primary-dark);
            margin-bottom: 8px; word-break: break-word;
        }
        .flashcard .card-translation {
            font-size: 1.3rem; color: var(--text); margin-top: 12px; padding-top: 12px;
            border-top: 1px dashed var(--border); width: 100%; word-break: break-word;
        }
        .flashcard .card-translation.hidden { display: none; }
        .flashcard .card-hint { font-size: 0.8rem; color: var(--text-muted); margin-top: 16px; }

        .study-actions { display: flex; gap: 10px; justify-content: center; flex-wrap: wrap; }
        .study-actions .btn { min-width: 120px; padding: 12px 20px; font-size: 0.95rem; }

        .study-result {
            text-align: center; padding: 40px 20px; background: var(--card-bg);
            border: 1px solid var(--border); border-radius: var(--radius); box-shadow: var(--shadow);
        }
        .study-result .big-emoji { font-size: 3.5rem; margin-bottom: 12px; }
        .study-result h2 { font-size: 1.3rem; margin-bottom: 8px; }
        .study-result p { color: var(--text-muted); margin-bottom: 20px; }
        .study-stats {
            display: flex; justify-content: center; gap: 24px; margin-bottom: 20px; flex-wrap: wrap;
        }
        .study-stat { text-align: center; }
        .study-stat .num { font-size: 1.6rem; font-weight: 700; color: var(--primary); }
        .study-stat .lbl { font-size: 0.8rem; color: var(--text-muted); }

        .import-section {
            background: var(--card-bg); border: 1px solid var(--border);
            border-radius: var(--radius); padding: 20px; box-shadow: var(--shadow); margin-bottom: 16px;
        }
        .import-section h3 { font-size: 1rem; margin-bottom: 12px; }
        .dropzone {
            border: 2px dashed var(--border); border-radius: 12px; padding: 40px 20px;
            text-align: center; cursor: pointer; transition: all 0.15s; background: #fafbfc;
        }
        .dropzone:hover, .dropzone.dragover {
            border-color: var(--primary); background: var(--primary-light);
        }
        .dropzone .dz-icon { font-size: 2.5rem; margin-bottom: 8px; }
        .dropzone .dz-text { font-size: 0.9rem; color: var(--text-muted); }
        .import-options { display: flex; gap: 16px; flex-wrap: wrap; margin: 16px 0; }
        .import-option { display: flex; flex-direction: column; gap: 4px; }
        .import-option label {
            font-size: 0.8rem; font-weight: 600; color: var(--text-muted);
        }
        .import-option select {
            padding: 7px 12px; border: 1px solid var(--border); border-radius: 8px;
            font-size: 0.85rem; font-family: inherit; background: var(--card-bg);
        }

        .preview-table-wrap {
            max-height: 400px; overflow-y: auto; border: 1px solid var(--border);
            border-radius: 8px; margin-top: 12px;
        }
        .preview-table { width: 100%; border-collapse: collapse; font-size: 0.8rem; }
        .preview-table th {
            position: sticky; top: 0; background: #f6f8fa; padding: 8px 10px;
            text-align: left; font-weight: 600; font-size: 0.75rem; color: var(--text-muted);
            text-transform: uppercase; border-bottom: 1px solid var(--border);
        }
        .preview-table td { padding: 7px 10px; border-bottom: 1px solid #eef0f2; }
        .preview-table tr.row-error td { background: var(--danger-light); }
        .preview-table tr.row-warning td { background: var(--warning-light); }
        .preview-table tr.row-comment td, .preview-table tr.row-empty td {
            background: #f6f8fa; color: var(--text-muted); font-style: italic;
        }

        .status-badge {
            display: inline-block; padding: 1px 7px; border-radius: 12px;
            font-size: 0.7rem; font-weight: 600;
        }
        .status-badge.ok { background: var(--success-light); color: var(--success); }
        .status-badge.err { background: var(--danger-light); color: var(--danger); }
        .status-badge.warn { background: var(--warning-light); color: var(--warning); }
        .status-badge.skip { background: #eef0f2; color: var(--text-muted); }

        .import-report {
            background: var(--success-light); border: 1px solid #a5d6a7;
            border-radius: 10px; padding: 16px 20px; margin-top: 12px;
        }
        .import-report h3 { color: var(--success); margin-bottom: 8px; }
        .import-report .report-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(100px, 1fr)); gap: 12px;
        }
        .report-item { text-align: center; }
        .report-item .num { font-size: 1.4rem; font-weight: 700; }
        .report-item .lbl { font-size: 0.78rem; color: var(--text-muted); }

        .export-section {
            background: var(--card-bg); border: 1px solid var(--border);
            border-radius: var(--radius); padding: 20px; box-shadow: var(--shadow);
        }
        .export-section h3 { font-size: 1rem; margin-bottom: 14px; }
        .export-options { display: flex; flex-direction: column; gap: 14px; margin-bottom: 20px; }
        .radio-group { display: flex; flex-direction: column; gap: 8px; }
        .radio-group label {
            display: flex; align-items: center; gap: 8px; font-size: 0.9rem; cursor: pointer;
        }

        .settings-section {
            background: var(--card-bg); border: 1px solid var(--border);
            border-radius: var(--radius); padding: 20px; box-shadow: var(--shadow); margin-bottom: 16px;
        }
        .settings-section h3 {
            font-size: 1rem; margin-bottom: 14px; display: flex; align-items: center; gap: 8px;
        }
        .setting-row {
            display: flex; align-items: center; justify-content: space-between;
            gap: 16px; padding: 10px 0; border-bottom: 1px solid #eef0f2; flex-wrap: wrap;
        }
        .setting-row:last-child { border-bottom: none; }
        .setting-row .setting-label { font-size: 0.9rem; font-weight: 500; }
        .setting-row .setting-desc { font-size: 0.78rem; color: var(--text-muted); }
        .setting-row select, .setting-row input {
            padding: 7px 12px; border: 1px solid var(--border); border-radius: 8px;
            font-size: 0.85rem; font-family: inherit; background: var(--card-bg); min-width: 160px;
        }

        .tag-cloud { display: flex; flex-wrap: wrap; gap: 8px; }
        .tag-cloud .tag-item {
            display: inline-flex; align-items: center; gap: 6px; padding: 6px 12px;
            border-radius: 20px; background: var(--primary-light); color: var(--primary-dark);
            font-size: 0.85rem; font-weight: 500; cursor: pointer;
            transition: all 0.15s; border: 1px solid transparent;
        }
        .tag-cloud .tag-item:hover { border-color: var(--primary); }
        .tag-cloud .tag-item .count {
            background: var(--primary); color: #fff; border-radius: 10px;
            padding: 0 6px; font-size: 0.7rem;
        }
        .tag-cloud .tag-item .tag-actions { display: none; gap: 2px; }
        .tag-cloud .tag-item:hover .tag-actions { display: inline-flex; }
        .tag-cloud .tag-item .tag-actions button {
            background: none; border: none; cursor: pointer;
            font-size: 0.75rem; padding: 0 2px; color: var(--primary-dark);
        }

        /* ===== ANALYTICS ===== */
        .analytics-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px; margin-bottom: 16px;
        }
        .analytics-card {
            background: var(--card-bg); border: 1px solid var(--border);
            border-radius: var(--radius); padding: 18px 20px; box-shadow: var(--shadow);
        }
        .analytics-card h3 {
            font-size: 0.9rem; font-weight: 600; color: var(--text-muted);
            margin-bottom: 12px; text-transform: uppercase; letter-spacing: 0.03em;
        }
        .analytics-big {
            font-size: 2rem; font-weight: 700; color: var(--primary); line-height: 1.1;
        }
        .analytics-sub { font-size: 0.8rem; color: var(--text-muted); margin-top: 4px; }
        .analytics-full { grid-column: 1 / -1; }

        .level-bars { display: flex; flex-direction: column; gap: 10px; }
        .level-bar-row { display: flex; align-items: center; gap: 10px; }
        .level-bar-row .lvl-label {
            font-size: 0.8rem; font-weight: 600; width: 90px;
            color: var(--text-muted); white-space: nowrap;
        }
        .level-bar-track {
            flex: 1; height: 14px; background: #eef0f2; border-radius: 10px; overflow: hidden;
        }
        .level-bar-fill {
            height: 100%; border-radius: 10px; transition: width 0.4s;
        }
        .level-bar-row .lvl-count {
            font-size: 0.8rem; font-weight: 600; width: 60px;
            text-align: right; color: var(--text);
        }

        .difficult-list { display: flex; flex-direction: column; gap: 8px; }
        .difficult-item {
            display: flex; align-items: center; justify-content: space-between;
            gap: 12px; padding: 10px 12px; background: #fafbfc; border: 1px solid #eef0f2;
            border-radius: 8px; font-size: 0.9rem;
        }
        .difficult-item .di-word { font-weight: 600; color: var(--primary-dark); }
        .difficult-item .di-trans { color: var(--text-muted); font-size: 0.8rem; }
        .difficult-item .di-errors {
            font-weight: 700; color: var(--danger); font-size: 0.85rem; white-space: nowrap;
        }

        .activity-bars {
            display: flex; align-items: flex-end; gap: 8px; height: 120px; padding-top: 10px;
        }
        .activity-bar-col {
            flex: 1; display: flex; flex-direction: column; align-items: center;
            gap: 4px; height: 100%; justify-content: flex-end;
        }
        .activity-bar {
            width: 100%; max-width: 40px; background: var(--primary);
            border-radius: 6px 6px 0 0; min-height: 2px; transition: height 0.4s;
        }
        .activity-bar-col .ab-label { font-size: 0.7rem; color: var(--text-muted); white-space: nowrap; }
        .activity-bar-col .ab-value { font-size: 0.7rem; font-weight: 600; color: var(--text); }

        .tag-dist-list { display: flex; flex-direction: column; gap: 8px; }
        .tag-dist-row { display: flex; align-items: center; gap: 10px; }
        .tag-dist-row .td-name {
            width: 120px; font-size: 0.85rem; font-weight: 500;
            overflow: hidden; text-overflow: ellipsis; white-space: nowrap;
        }
        .tag-dist-row .td-track {
            flex: 1; height: 12px; background: #eef0f2; border-radius: 8px; overflow: hidden;
        }
        .tag-dist-row .td-fill { height: 100%; background: var(--primary); border-radius: 8px; }
        .tag-dist-row .td-count {
            font-size: 0.8rem; font-weight: 600; color: var(--text-muted);
            width: 40px; text-align: right;
        }

        /* NEW: стили для панели «Сложные» */
        .difficult-row-actions { display: flex; gap: 4px; flex-wrap: wrap; }
        .difficult-badge {
            display: inline-flex; align-items: center; gap: 4px;
            padding: 2px 8px; border-radius: 20px;
            background: var(--danger-light); color: var(--danger);
            font-size: 0.75rem; font-weight: 600;
        }
        .difficult-badge.ok { background: var(--success-light); color: var(--success); }

        .toast-container {
            position: fixed; bottom: 20px; right: 20px; z-index: 2000;
            display: flex; flex-direction: column; gap: 8px;
        }
        .toast {
            padding: 10px 18px; border-radius: 8px; background: #323232; color: #fff;
            font-size: 0.85rem; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
            animation: slideIn 0.2s ease; max-width: 320px;
        }
        .toast.success { background: var(--success); }
        .toast.error { background: var(--danger); }
        .toast.warning { background: var(--warning); }
        @keyframes slideIn {
            from { transform: translateX(100%); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }

        .hidden { display: none !important; }
        .text-muted { color: var(--text-muted); }
        .mt-8 { margin-top: 8px; }
        .mt-12 { margin-top: 12px; }
        .mb-8 { margin-bottom: 8px; }
        .flex { display: flex; }
        .flex-wrap { flex-wrap: wrap; }
        .gap-8 { gap: 8px; }
        .items-center { align-items: center; }

        @media (max-width: 640px) {
            .app { padding: 10px; }
            .app-header h1 { font-size: 1.2rem; }
            .header-actions .btn { padding: 6px 10px; font-size: 0.8rem; }
            .nav-tab { padding: 8px 12px; font-size: 0.82rem; }
            .cards-table .hide-mobile { display: none; }
            .flashcard { padding: 28px 16px; }
            .flashcard .card-word { font-size: 1.5rem; }
            .flashcard .card-translation { font-size: 1.1rem; }
            .study-actions .btn { min-width: 100px; padding: 10px 14px; font-size: 0.85rem; }
            .toolbar { flex-direction: column; align-items: stretch; }
            .toolbar .search-input { min-width: auto; }
            .setting-row { flex-direction: column; align-items: flex-start; }
            .setting-row select, .setting-row input { min-width: 100%; }
            .analytics-big { font-size: 1.6rem; }
            .level-bar-row .lvl-label { width: 70px; }
            .tag-dist-row .td-name { width: 80px; }
        }
    </style>
</head>
<body>
<div class="app">
    <header class="app-header">
        <h1>Flashcards</h1>
        <div class="header-actions">
            <button class="btn btn-primary" id="btnAddCard">➕ Добавить</button>
            <button class="btn" id="btnGoImport">📥 Импорт</button>
            <button class="btn" id="btnGoExport">📤 Экспорт</button>
        </div>
    </header>

    <nav class="nav-tabs">
        <button class="nav-tab active" data-panel="cards">📇 Карточки</button>
        <button class="nav-tab" data-panel="study">🎯 Учить</button>
        <button class="nav-tab" data-panel="difficult">🔥 Сложные</button>
        <button class="nav-tab" data-panel="import">📥 Импорт</button>
        <button class="nav-tab" data-panel="export">📤 Экспорт</button>
        <button class="nav-tab" data-panel="tags">🏷️ Теги</button>
        <button class="nav-tab" data-panel="analytics">📊 Аналитика</button>
        <button class="nav-tab" data-panel="settings">⚙️ Настройки</button>
    </nav>

    <!-- ===== PANEL: Cards ===== -->
    <section class="panel active" id="panel-cards">
        <div class="toolbar">
            <input type="text" class="search-input" id="searchInput" placeholder="🔍 Поиск по слову или переводу...">
            <select class="tag-filter-select" id="tagFilter">
                <option value="">Все теги</option>
            </select>
            <button class="btn btn-sm btn-danger hidden" id="btnBulkDelete">🗑 Удалить выбранные (<span id="bulkCount">0</span>)</button>
        </div>
        <div class="cards-table-wrap">
            <table class="cards-table">
                <thead>
                    <tr>
                        <th style="width:32px;"><input type="checkbox" id="selectAllCards"></th>
                        <th>Слово</th>
                        <th>Перевод</th>
                        <th class="hide-mobile">Теги</th>
                        <th class="hide-mobile">Прогресс</th>
                        <th style="width:120px;">Действия</th>
                    </tr>
                </thead>
                <tbody id="cardsTableBody"></tbody>
            </table>
            <div class="empty-state" id="cardsEmptyState">
                <span class="emoji">📭</span>
                Карточек пока нет. Добавьте первую или импортируйте словарь.
            </div>
        </div>
    </section>

    <!-- ===== PANEL: Study ===== -->
    <section class="panel" id="panel-study">
        <div class="study-container">
            <div class="study-setup" id="studySetup">
                <h2>Настройка сессии</h2>
                <div class="study-options">
                    <div class="study-option">
                        <label for="studyTagFilter">Тег:</label>
                        <select id="studyTagFilter"><option value="">Все теги</option></select>
                    </div>
                    <div class="study-option">
                        <label for="studyDirection">Направление:</label>
                        <select id="studyDirection">
                            <option value="foreign-native">Иностранное → Родное</option>
                            <option value="native-foreign">Родное → Иностранное</option>
                        </select>
                    </div>
                    <div class="study-option">
                        <label for="studyLimit">Количество:</label>
                        <select id="studyLimit">
                            <option value="0">Все доступные</option>
                            <option value="10">10 карточек</option>
                            <option value="20">20 карточек</option>
                            <option value="50">50 карточек</option>
                        </select>
                    </div>
                </div>
                <div class="study-info" id="studyInfo">Загрузка...</div>
                <button class="btn btn-primary" id="btnStartStudy" style="width:100%;padding:12px;font-size:1rem;">▶ Начать сессию</button>
            </div>

            <div id="studySession" class="hidden">
                <div class="session-header">
                    <div class="session-progress">
                        <div class="session-progress-bar" id="sessionProgressBar" style="width:0%"></div>
                    </div>
                    <span class="session-counter" id="sessionCounter">0 / 0</span>
                </div>
                <div class="flashcard" id="flashcard">
                    <div class="card-tags" id="cardTags"></div>
                    <div class="card-word" id="cardWord"></div>
                    <div class="card-translation hidden" id="cardTranslation"></div>
                    <div class="card-hint" id="cardHint">Нажмите «Показать перевод», чтобы проверить себя</div>
                </div>
                <div class="study-actions" id="studyActionsBefore">
                    <button class="btn btn-primary" id="btnShowTranslation" style="min-width:200px;">👁 Показать перевод</button>
                </div>
                <div class="study-actions hidden" id="studyActionsAfter">
                    <button class="btn btn-danger" id="btnDontKnow">✗ Не знаю</button>
                    <button class="btn btn-success" id="btnKnow">✓ Знаю</button>
                </div>
                <div class="study-actions mt-12">
                    <button class="btn btn-sm" id="btnEndSession">Завершить сессию</button>
                </div>
            </div>

            <div id="studyResult" class="study-result hidden">
                <div class="big-emoji">🎉</div>
                <h2>Сессия завершена!</h2>
                <p>Отличная работа. Продолжайте в том же духе!</p>
                <div class="study-stats">
                    <div class="study-stat"><div class="num" id="statTotal">0</div><div class="lbl">Всего</div></div>
                    <div class="study-stat"><div class="num" id="statCorrect" style="color:var(--success);">0</div><div class="lbl">Знаю</div></div>
                    <div class="study-stat"><div class="num" id="statWrong" style="color:var(--danger);">0</div><div class="lbl">Не знаю</div></div>
                </div>
                <button class="btn btn-primary" id="btnNewSession">Новая сессия</button>
            </div>
        </div>
    </section>

    <!-- ===== PANEL: Difficult (NEW) ===== -->
    <section class="panel" id="panel-difficult">
        <div class="toolbar">
            <input type="text" class="search-input" id="difficultSearchInput" placeholder="🔍 Поиск по слову или переводу...">
            <select class="tag-filter-select" id="difficultTagFilter">
                <option value="">Все теги</option>
            </select>
            <button class="btn btn-sm btn-primary" id="btnStudyDifficult">🎯 Учить эти карточки</button>
            <button class="btn btn-sm btn-danger hidden" id="btnClearDifficult">🗑 Очистить список</button>
        </div>
        <div class="study-info" id="difficultInfo" style="margin-bottom:12px;">Загрузка...</div>
        <div class="cards-table-wrap">
            <table class="cards-table">
                <thead>
                    <tr>
                        <th>Слово</th>
                        <th>Перевод</th>
                        <th class="hide-mobile">Теги</th>
                        <th class="hide-mobile">Ошибок</th>
                        <th class="hide-mobile">Последний раз</th>
                        <th style="width:190px;">Действия</th>
                    </tr>
                </thead>
                <tbody id="difficultTableBody"></tbody>
            </table>
            <div class="empty-state" id="difficultEmptyState">
                <span class="emoji">✨</span>
                Здесь пока пусто. Карточки, которые вы отметили как «Не знаю» на сессии, будут появляться здесь.
            </div>
        </div>
    </section>

    <!-- ===== PANEL: Import ===== -->
    <section class="panel" id="panel-import">
        <div class="import-section">
            <h3>📥 Импорт из TXT</h3>
            <div class="dropzone" id="dropzone">
                <div class="dz-icon">📄</div>
                <div class="dz-text">Перетащите .txt файл сюда или нажмите для выбора</div>
                <input type="file" id="fileInput" accept=".txt" hidden>
            </div>
            <div class="import-options">
                <div class="import-option">
                    <label>Разделитель полей</label>
                    <select id="importFieldSep">
                        <option value="|">| (вертикальная черта)</option>
                        <option value=";">; (точка с запятой)</option>
                        <option value="\t">Табуляция</option>
                    </select>
                </div>
                <div class="import-option">
                    <label>Разделитель тегов</label>
                    <select id="importTagSep">
                        <option value=",">, (запятая)</option>
                        <option value=";">; (точка с запятой)</option>
                    </select>
                </div>
                <div class="import-option">
                    <label>Дубликаты</label>
                    <select id="importDupStrategy">
                        <option value="skip">Пропустить</option>
                        <option value="overwrite">Перезаписать</option>
                        <option value="add">Добавить как новую</option>
                    </select>
                </div>
            </div>
            <div id="importPreviewWrap" class="hidden">
                <h3 style="margin-top:16px;">Предпросмотр <span id="importPreviewCount" class="text-muted" style="font-weight:400;font-size:0.85rem;"></span></h3>
                <div class="preview-table-wrap">
                    <table class="preview-table">
                        <thead>
                            <tr><th>#</th><th>Слово</th><th>Перевод</th><th>Теги</th><th>Статус</th></tr>
                        </thead>
                        <tbody id="importPreviewBody"></tbody>
                    </table>
                </div>
                <div class="modal-actions" style="justify-content:flex-start;margin-top:12px;">
                    <button class="btn btn-success" id="btnDoImport">✅ Импортировать</button>
                    <button class="btn" id="btnCancelImport">Отмена</button>
                </div>
            </div>
            <div id="importReportWrap" class="hidden"></div>
        </div>
    </section>

    <!-- ===== PANEL: Export ===== -->
    <section class="panel" id="panel-export">
        <div class="export-section">
            <h3>📤 Экспорт в TXT</h3>
            <div class="export-options">
                <div>
                    <label style="font-weight:600;font-size:0.85rem;display:block;margin-bottom:6px;">Что экспортировать:</label>
                    <div class="radio-group">
                        <label><input type="radio" name="exportScope" value="all" checked> Все карточки</label>
                        <label><input type="radio" name="exportScope" value="tag"> Только с тегом:</label>
                        <select id="exportTagSelect" style="margin-left:24px;padding:6px 10px;border:1px solid var(--border);border-radius:6px;font-size:0.85rem;" disabled>
                            <option value="">— выберите тег —</option>
                        </select>
                    </div>
                </div>
                <div>
                    <label style="font-weight:600;font-size:0.85rem;display:block;margin-bottom:6px;">Формат:</label>
                    <div class="radio-group">
                        <label><input type="radio" name="exportFormat" value="simple" checked> Обычный (слово, перевод, теги)</label>
                        <label><input type="radio" name="exportFormat" value="extended"> Расширенный (с прогрессом)</label>
                    </div>
                </div>
                <div style="display:flex;gap:12px;flex-wrap:wrap;">
                    <div>
                        <label style="font-weight:600;font-size:0.8rem;display:block;margin-bottom:3px;">Разделитель полей</label>
                        <select id="exportFieldSep" style="padding:6px 10px;border:1px solid var(--border);border-radius:6px;font-size:0.85rem;">
                            <option value="|">|</option><option value=";">;</option><option value="\t">Табуляция</option>
                        </select>
                    </div>
                    <div>
                        <label style="font-weight:600;font-size:0.8rem;display:block;margin-bottom:3px;">Разделитель тегов</label>
                        <select id="exportTagSep" style="padding:6px 10px;border:1px solid var(--border);border-radius:6px;font-size:0.85rem;">
                            <option value=",">,</option><option value=";">;</option>
                        </select>
                    </div>
                </div>
            </div>
            <button class="btn btn-primary" id="btnDoExport" style="padding:12px 24px;font-size:1rem;">💾 Скачать .txt</button>
        </div>
    </section>

    <!-- ===== PANEL: Tags ===== -->
    <section class="panel" id="panel-tags">
        <div class="settings-section">
            <h3>🏷️ Облако тегов</h3>
            <div class="tag-cloud" id="tagCloud"></div>
            <div class="empty-state hidden" id="tagsEmptyState" style="padding:30px;">
                <span class="emoji">🏷️</span>
                Тегов пока нет. Добавьте теги к карточкам.
            </div>
        </div>
    </section>

    <!-- ===== PANEL: Analytics ===== -->
    <section class="panel" id="panel-analytics">
        <div class="analytics-grid" id="analyticsGrid"></div>
    </section>

    <!-- ===== PANEL: Settings ===== -->
    <section class="panel" id="panel-settings">
        <div class="settings-section">
            <h3>⚙️ Настройки</h3>
            <div class="setting-row">
                <div>
                    <div class="setting-label">Направление изучения</div>
                    <div class="setting-desc">По умолчанию для сессий</div>
                </div>
                <select id="settingsDirection">
                    <option value="foreign-native">Иностранное → Родное</option>
                    <option value="native-foreign">Родное → Иностранное</option>
                </select>
            </div>
            <div class="setting-row">
                <div>
                    <div class="setting-label">Интервалы повторения (часы)</div>
                    <div class="setting-desc">Через запятую, для уровней 1–5</div>
                </div>
                <input type="text" id="settingsIntervals" value="4, 24, 72, 168, 720" style="min-width:200px;">
            </div>
            <div class="setting-row">
                <div>
                    <div class="setting-label">Хранилище</div>
                    <div class="setting-desc">Все данные хранятся локально в вашем браузере</div>
                </div>
                <button class="btn btn-sm btn-danger" id="btnClearAllData">🗑 Очистить все данные</button>
            </div>
        </div>
    </section>
</div>

<!-- Modal: Card form -->
<div class="modal-overlay" id="cardModal">
    <div class="modal">
        <h2 id="cardModalTitle">Добавить карточку</h2>
        <div class="form-group">
            <label>Слово <span class="required">*</span></label>
            <input type="text" id="cardWordInput" placeholder="Например: hola">
            <div class="error-text" id="cardWordError">Введите слово</div>
        </div>
        <div class="form-group">
            <label>Перевод <span class="required">*</span></label>
            <input type="text" id="cardTranslationInput" placeholder="Например: привет, здравствуйте">
            <div class="hint">Несколько значений можно разделить через ;</div>
            <div class="error-text" id="cardTranslationError">Введите перевод</div>
        </div>
        <div class="form-group">
            <label>Теги</label>
            <div class="tag-input-wrap" id="tagInputWrap">
                <input type="text" id="tagInputField" placeholder="Введите тег и нажмите Enter">
            </div>
            <div class="hint">Существующие теги: <span id="existingTagsHint">—</span></div>
        </div>
        <div class="modal-actions">
            <button class="btn" id="btnCancelCard">Отмена</button>
            <button class="btn btn-primary" id="btnSaveCard">Сохранить</button>
        </div>
    </div>
</div>

<!-- Modal: Confirm -->
<div class="modal-overlay" id="confirmModal">
    <div class="modal">
        <h2 id="confirmTitle">Подтверждение</h2>
        <p id="confirmText" style="color:var(--text-muted);margin-bottom:20px;"></p>
        <div class="modal-actions">
            <button class="btn" id="btnConfirmNo">Отмена</button>
            <button class="btn btn-danger" id="btnConfirmYes">Удалить</button>
        </div>
    </div>
</div>

<div class="toast-container" id="toastContainer"></div>

<script>
// ============================================================
// DATA LAYER
// ============================================================
const STORAGE_KEYS = {
    CARDS: 'flashcards_cards',
    SETTINGS: 'flashcards_settings',
    TAGS: 'flashcards_tags',
    DIFFICULT: 'flashcards_difficult' // NEW
};

function loadData(key, fallback) {
    try {
        const raw = localStorage.getItem(key);
        return raw ? JSON.parse(raw) : fallback;
    } catch { return fallback; }
}
function saveData(key, value) {
    try { localStorage.setItem(key, JSON.stringify(value)); }
    catch (e) { toast('Ошибка сохранения: возможно, превышен лимит хранилища', 'error'); }
}

let cards = loadData(STORAGE_KEYS.CARDS, []);
let settings = loadData(STORAGE_KEYS.SETTINGS, {
    direction: 'foreign-native',
    intervals: [4, 24, 72, 168, 720],
    importFieldSep: '|', importTagSep: ',',
    exportFieldSep: '|', exportTagSep: ',', exportFormat: 'simple'
});
let knownTags = loadData(STORAGE_KEYS.TAGS, []);
let difficultIds = new Set(loadData(STORAGE_KEYS.DIFFICULT, [])); // NEW

function saveCards() { saveData(STORAGE_KEYS.CARDS, cards); }
function saveSettings() { saveData(STORAGE_KEYS.SETTINGS, settings); }
function saveTags() { saveData(STORAGE_KEYS.TAGS, knownTags); }
function saveDifficult() { saveData(STORAGE_KEYS.DIFFICULT, [...difficultIds]); } // NEW

function rebuildKnownTags() {
    const set = new Set();
    cards.forEach(c => (c.tags || []).forEach(t => set.add(t)));
    knownTags = [...set].sort((a, b) => a.localeCompare(b, 'ru'));
    saveTags();
}

// ============================================================
// UTILS
// ============================================================
function uuid() {
    return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, c => {
        const r = Math.random() * 16 | 0;
        return (c === 'x' ? r : (r & 0x3 | 0x8)).toString(16);
    });
}
function nowISO() { return new Date().toISOString(); }
function formatDate(iso) {
    if (!iso) return '—';
    try {
        return new Date(iso).toLocaleString('ru-RU', { day: '2-digit', month: '2-digit', year: '2-digit', hour: '2-digit', minute: '2-digit' });
    } catch { return iso; }
}
function escapeHtml(str) {
    const div = document.createElement('div');
    div.textContent = str;
    return div.innerHTML;
}
function toast(message, type = '') {
    const container = document.getElementById('toastContainer');
    const el = document.createElement('div');
    el.className = 'toast ' + type;
    el.textContent = message;
    container.appendChild(el);
    setTimeout(() => {
        el.style.opacity = '0'; el.style.transition = 'opacity 0.3s';
        setTimeout(() => el.remove(), 300);
    }, 3000);
}

// ============================================================
// INTERVAL ALGORITHM
// ============================================================
function getNextReviewDate(repetitionLevel) {
    const intervals = settings.intervals.length ? settings.intervals : [4, 24, 72, 168, 720];
    const idx = Math.min(repetitionLevel, intervals.length - 1);
    const hours = intervals[idx];
    const d = new Date();
    d.setHours(d.getHours() + hours);
    return d.toISOString();
}
function updateCardProgress(card, correct) {
    card.lastReviewedAt = nowISO();
    if (correct) {
        card.correctCount = (card.correctCount || 0) + 1;
        card.repetitionLevel = (card.repetitionLevel || 0) + 1;
        card.nextReviewAt = getNextReviewDate(card.repetitionLevel);
    } else {
        card.wrongCount = (card.wrongCount || 0) + 1;
        card.repetitionLevel = 0;
        const d = new Date();
        d.setMinutes(d.getMinutes() + 10);
        card.nextReviewAt = d.toISOString();
    }
    card.updatedAt = nowISO();
}
function getDueCards(tagFilter) {
    const now = new Date().toISOString();
    let due = cards.filter(c => !c.nextReviewAt || c.nextReviewAt <= now);
    if (tagFilter) due = due.filter(c => (c.tags || []).includes(tagFilter));
    return due;
}

// ============================================================
// NAVIGATION
// ============================================================
document.querySelectorAll('.nav-tab').forEach(tab => {
    tab.addEventListener('click', () => {
        document.querySelectorAll('.nav-tab').forEach(t => t.classList.remove('active'));
        document.querySelectorAll('.panel').forEach(p => p.classList.remove('active'));
        tab.classList.add('active');
        document.getElementById('panel-' + tab.dataset.panel).classList.add('active');
        if (tab.dataset.panel === 'tags') renderTagCloud();
        if (tab.dataset.panel === 'study') refreshStudySetup();
        if (tab.dataset.panel === 'analytics') renderAnalytics();
        if (tab.dataset.panel === 'difficult') renderDifficultList(); // NEW
    });
});
function switchToPanel(name) {
    document.querySelectorAll('.nav-tab').forEach(t => {
        t.classList.toggle('active', t.dataset.panel === name);
    });
    document.querySelectorAll('.panel').forEach(p => p.classList.remove('active'));
    const panel = document.getElementById('panel-' + name);
    if (panel) panel.classList.add('active');
}

// ============================================================
// CARDS LIST
// ============================================================
let selectedCardIds = new Set();

function renderCardsList() {
    const search = (document.getElementById('searchInput').value || '').toLowerCase().trim();
    const tagFilter = document.getElementById('tagFilter').value;
    const tbody = document.getElementById('cardsTableBody');
    const emptyState = document.getElementById('cardsEmptyState');

    let filtered = cards;
    if (search) filtered = filtered.filter(c =>
        c.word.toLowerCase().includes(search) || c.translation.toLowerCase().includes(search)
    );
    if (tagFilter) filtered = filtered.filter(c => (c.tags || []).includes(tagFilter));

    filtered = [...filtered].sort((a, b) => {
        if (a.nextReviewAt && b.nextReviewAt) return a.nextReviewAt.localeCompare(b.nextReviewAt);
        if (a.nextReviewAt) return -1;
        if (b.nextReviewAt) return 1;
        return (b.createdAt || '').localeCompare(a.createdAt || '');
    });

    if (!filtered.length) {
        tbody.innerHTML = '';
        emptyState.classList.remove('hidden');
        emptyState.querySelector('.emoji').textContent = cards.length ? '🔍' : '📭';
        emptyState.lastChild.textContent = cards.length
            ? ' Ничего не найдено. Попробуйте изменить фильтры.'
            : ' Карточек пока нет. Добавьте первую или импортируйте словарь.';
    } else {
        emptyState.classList.add('hidden');
        tbody.innerHTML = filtered.map(c => {
            const isChecked = selectedCardIds.has(c.id);
            const level = Math.min(c.repetitionLevel || 0, 4);
            return `<tr>
                <td><input type="checkbox" class="card-checkbox" data-id="${c.id}" ${isChecked ? 'checked' : ''}></td>
                <td class="word-cell">${escapeHtml(c.word)}</td>
                <td>${escapeHtml(c.translation)}</td>
                <td class="hide-mobile">${(c.tags || []).map(t => `<span class="tag-badge">${escapeHtml(t)}</span>`).join(' ')}</td>
                <td class="hide-mobile">
                    <span class="progress-badge">
                        <span class="progress-dot level-${level}"></span>
                        Ур. ${c.repetitionLevel || 0} · ✓${c.correctCount || 0} ✗${c.wrongCount || 0}
                    </span>
                </td>
                <td>
                    <div class="actions-cell">
                        <button class="btn btn-sm btn-edit-card" data-id="${c.id}" title="Редактировать">✏️</button>
                        <button class="btn btn-sm btn-delete-card" data-id="${c.id}" title="Удалить">🗑</button>
                    </div>
                </td>
            </tr>`;
        }).join('');

        tbody.querySelectorAll('.card-checkbox').forEach(cb => {
            cb.addEventListener('change', () => {
                if (cb.checked) selectedCardIds.add(cb.dataset.id);
                else selectedCardIds.delete(cb.dataset.id);
                updateBulkDeleteButton();
            });
        });
        tbody.querySelectorAll('.btn-edit-card').forEach(btn => {
            btn.addEventListener('click', () => openCardModal(btn.dataset.id));
        });
        tbody.querySelectorAll('.btn-delete-card').forEach(btn => {
            btn.addEventListener('click', () => deleteCardWithConfirm(btn.dataset.id));
        });
    }
    updateBulkDeleteButton();
    updateTagFilterSelects();
}

function updateBulkDeleteButton() {
    const btn = document.getElementById('btnBulkDelete');
    const count = selectedCardIds.size;
    document.getElementById('bulkCount').textContent = count;
    btn.classList.toggle('hidden', count === 0);
}

document.getElementById('selectAllCards').addEventListener('change', function() {
    const checked = this.checked;
    document.querySelectorAll('.card-checkbox').forEach(cb => {
        cb.checked = checked;
        if (checked) selectedCardIds.add(cb.dataset.id);
        else selectedCardIds.delete(cb.dataset.id);
    });
    updateBulkDeleteButton();
});

document.getElementById('btnBulkDelete').addEventListener('click', () => {
    if (!selectedCardIds.size) return;
    showConfirm(
        'Удалить выбранные карточки?',
        `Будет удалено карточек: ${selectedCardIds.size}. Это действие нельзя отменить.`,
        () => {
            cards = cards.filter(c => !selectedCardIds.has(c.id));
            selectedCardIds.forEach(id => difficultIds.delete(id)); // NEW
            saveDifficult(); // NEW
            selectedCardIds.clear();
            saveCards();
            rebuildKnownTags();
            renderCardsList();
            renderDifficultList(); // NEW
            toast(`Удалено карточек: ${selectedCardIds.size}`, 'success');
        }
    );
});

document.getElementById('searchInput').addEventListener('input', renderCardsList);
document.getElementById('tagFilter').addEventListener('change', renderCardsList);

// ============================================================
// CARD MODAL
// ============================================================
let editingCardId = null;
let modalTags = [];

function openCardModal(cardId) {
    editingCardId = cardId || null;
    const modal = document.getElementById('cardModal');
    const title = document.getElementById('cardModalTitle');
    const wordInput = document.getElementById('cardWordInput');
    const transInput = document.getElementById('cardTranslationInput');
    const errorWord = document.getElementById('cardWordError');
    const errorTrans = document.getElementById('cardTranslationError');

    wordInput.value = ''; transInput.value = '';
    wordInput.classList.remove('error'); transInput.classList.remove('error');
    errorWord.style.display = 'none'; errorTrans.style.display = 'none';
    modalTags = [];

    if (cardId) {
        title.textContent = 'Редактировать карточку';
        const card = cards.find(c => c.id === cardId);
        if (card) {
            wordInput.value = card.word;
            transInput.value = card.translation;
            modalTags = [...(card.tags || [])];
        }
    } else {
        title.textContent = 'Добавить карточку';
    }

    renderTagInputChips();
    updateExistingTagsHint();
    modal.classList.add('open');
    setTimeout(() => wordInput.focus(), 100);
}

function renderTagInputChips() {
    const wrap = document.getElementById('tagInputWrap');
    const input = document.getElementById('tagInputField');
    wrap.querySelectorAll('.tag-chip').forEach(el => el.remove());
    modalTags.forEach((tag, i) => {
        const chip = document.createElement('span');
        chip.className = 'tag-chip';
        chip.innerHTML = `${escapeHtml(tag)} <button type="button" data-idx="${i}">×</button>`;
        chip.querySelector('button').addEventListener('click', () => {
            modalTags.splice(i, 1); renderTagInputChips();
        });
        wrap.insertBefore(chip, input);
    });
}
function updateExistingTagsHint() {
    const hint = document.getElementById('existingTagsHint');
    const available = knownTags.filter(t => !modalTags.includes(t));
    hint.textContent = available.length ? available.slice(0, 10).join(', ') + (available.length > 10 ? '…' : '') : '—';
}

document.getElementById('tagInputField').addEventListener('keydown', e => {
    if (e.key === 'Enter' || e.key === ',') {
        e.preventDefault();
        const input = e.target;
        const val = input.value.trim().replace(/,$/, '');
        if (val && !modalTags.includes(val)) {
            modalTags.push(val); renderTagInputChips(); updateExistingTagsHint();
        }
        input.value = '';
    }
    if (e.key === 'Backspace' && !e.target.value && modalTags.length) {
        modalTags.pop(); renderTagInputChips(); updateExistingTagsHint();
    }
});

document.getElementById('btnCancelCard').addEventListener('click', () => {
    document.getElementById('cardModal').classList.remove('open');
});

document.getElementById('btnSaveCard').addEventListener('click', () => {
    const word = document.getElementById('cardWordInput').value.trim();
    const translation = document.getElementById('cardTranslationInput').value.trim();
    const errorWord = document.getElementById('cardWordError');
    const errorTrans = document.getElementById('cardTranslationError');
    let valid = true;

    if (!word) {
        document.getElementById('cardWordInput').classList.add('error');
        errorWord.style.display = 'block'; valid = false;
    } else {
        document.getElementById('cardWordInput').classList.remove('error');
        errorWord.style.display = 'none';
    }
    if (!translation) {
        document.getElementById('cardTranslationInput').classList.add('error');
        errorTrans.style.display = 'block'; valid = false;
    } else {
        document.getElementById('cardTranslationInput').classList.remove('error');
        errorTrans.style.display = 'none';
    }
    if (!valid) return;

    if (editingCardId) {
        const card = cards.find(c => c.id === editingCardId);
        if (card) {
            card.word = word; card.translation = translation;
            card.tags = [...modalTags]; card.updatedAt = nowISO();
        }
        toast('Карточка обновлена', 'success');
    } else {
        cards.push({
            id: uuid(), word, translation, tags: [...modalTags],
            createdAt: nowISO(), updatedAt: nowISO(),
            repetitionLevel: 0, nextReviewAt: null, lastReviewedAt: null,
            correctCount: 0, wrongCount: 0
        });
        toast('Карточка добавлена', 'success');
    }
    saveCards(); rebuildKnownTags(); renderCardsList(); renderDifficultList();
    document.getElementById('cardModal').classList.remove('open');
});

// ============================================================
// DELETE CARD
// ============================================================
function deleteCardWithConfirm(id) {
    const card = cards.find(c => c.id === id);
    if (!card) return;
    showConfirm(
        'Удалить карточку?',
        `«${card.word}» — ${card.translation}. Это действие нельзя отменить.`,
        () => {
            cards = cards.filter(c => c.id !== id);
            selectedCardIds.delete(id);
            difficultIds.delete(id); saveDifficult(); // NEW
            saveCards(); rebuildKnownTags(); renderCardsList(); renderDifficultList();
            toast('Карточка удалена', 'success');
        }
    );
}

document.getElementById('btnAddCard').addEventListener('click', () => openCardModal());
document.getElementById('btnGoImport').addEventListener('click', () => switchToPanel('import'));
document.getElementById('btnGoExport').addEventListener('click', () => switchToPanel('export'));

// ============================================================
// CONFIRM MODAL
// ============================================================
let confirmCallback = null;
function showConfirm(title, text, cb) {
    confirmCallback = cb;
    document.getElementById('confirmTitle').textContent = title;
    document.getElementById('confirmText').textContent = text;
    document.getElementById('confirmModal').classList.add('open');
}
document.getElementById('btnConfirmNo').addEventListener('click', () => {
    document.getElementById('confirmModal').classList.remove('open');
    confirmCallback = null;
});
document.getElementById('btnConfirmYes').addEventListener('click', () => {
    if (confirmCallback) confirmCallback();
    document.getElementById('confirmModal').classList.remove('open');
    confirmCallback = null;
});

// ============================================================
// TAG FILTER SELECTS
// ============================================================
function updateTagFilterSelects() {
    const filter = document.getElementById('tagFilter');
    const studyFilter = document.getElementById('studyTagFilter');
    const exportTag = document.getElementById('exportTagSelect');
    const difficultTag = document.getElementById('difficultTagFilter'); // NEW
    const currentFilter = filter.value;
    const currentDiffFilter = difficultTag.value; // NEW

    filter.innerHTML = '<option value="">Все теги</option>' +
        knownTags.map(t => `<option value="${escapeHtml(t)}">${escapeHtml(t)}</option>`).join('');
    filter.value = knownTags.includes(currentFilter) ? currentFilter : '';

    studyFilter.innerHTML = '<option value="">Все теги</option>' +
        knownTags.map(t => `<option value="${escapeHtml(t)}">${escapeHtml(t)}</option>`).join('');

    exportTag.innerHTML = '<option value="">— выберите тег —</option>' +
        knownTags.map(t => `<option value="${escapeHtml(t)}">${escapeHtml(t)}</option>`).join('');

    difficultTag.innerHTML = '<option value="">Все теги</option>' + // NEW
        knownTags.map(t => `<option value="${escapeHtml(t)}">${escapeHtml(t)}</option>`).join('');
    difficultTag.value = knownTags.includes(currentDiffFilter) ? currentDiffFilter : ''; // NEW
}

document.querySelectorAll('input[name="exportScope"]').forEach(r => {
    r.addEventListener('change', function() {
        document.getElementById('exportTagSelect').disabled = this.value !== 'tag';
    });
});

// ============================================================
// STUDY SESSION
// ============================================================
let sessionCards = [];
let sessionIndex = 0;
let sessionCorrect = 0;
let sessionWrong = 0;
let sessionDirection = 'foreign-native';
let translationVisible = false;
let sessionCardResults = [];

function refreshStudySetup() {
    const tagFilter = document.getElementById('studyTagFilter').value;
    const due = getDueCards(tagFilter);
    const info = document.getElementById('studyInfo');
    const btn = document.getElementById('btnStartStudy');

    if (!due.length) {
        info.textContent = !cards.length
            ? 'Нет карточек. Добавьте или импортируйте словарь.'
            : 'Нет карточек, готовых к повторению. Все карточки уже изучены или ожидают следующего повторения.';
        btn.disabled = true;
    } else {
        info.textContent = `Доступно для повторения: ${due.length} карточек`;
        btn.disabled = false;
    }
    document.getElementById('studyDirection').value = settings.direction || 'foreign-native';
}

document.getElementById('studyTagFilter').addEventListener('change', refreshStudySetup);
document.getElementById('btnStartStudy').addEventListener('click', startStudySession);

function startStudySession() {
    const tagFilter = document.getElementById('studyTagFilter').value;
    sessionDirection = document.getElementById('studyDirection').value;
    const limit = parseInt(document.getElementById('studyLimit').value) || 0;

    let due = getDueCards(tagFilter);
    due = [...due].sort(() => Math.random() - 0.5);
    if (limit > 0) due = due.slice(0, limit);

    if (!due.length) { toast('Нет карточек для повторения', 'warning'); return; }
    beginSessionWithCards(due);
}

// NEW: общий запуск сессии с набором карточек
function beginSessionWithCards(cardsToUse) {
    sessionCards = cardsToUse.map(c => ({ ...c }));
    sessionIndex = 0; sessionCorrect = 0; sessionWrong = 0; sessionCardResults = [];

    document.getElementById('studySetup').classList.add('hidden');
    document.getElementById('studySession').classList.remove('hidden');
    document.getElementById('studyResult').classList.add('hidden');
    document.getElementById('studyActionsBefore').classList.remove('hidden');
    document.getElementById('studyActionsAfter').classList.add('hidden');

    showSessionCard();
}

function showSessionCard() {
    if (sessionIndex >= sessionCards.length) { endSession(); return; }
    const card = sessionCards[sessionIndex];
    const wordEl = document.getElementById('cardWord');
    const transEl = document.getElementById('cardTranslation');
    const tagsEl = document.getElementById('cardTags');
    const hintEl = document.getElementById('cardHint');

    if (sessionDirection === 'foreign-native') {
        wordEl.textContent = card.word; transEl.textContent = card.translation;
    } else {
        wordEl.textContent = card.translation; transEl.textContent = card.word;
    }
    transEl.classList.add('hidden'); translationVisible = false;
    hintEl.textContent = 'Нажмите «Показать перевод», чтобы проверить себя';
    tagsEl.innerHTML = (card.tags || []).map(t => `<span class="tag-badge">${escapeHtml(t)}</span>`).join('');

    document.getElementById('studyActionsBefore').classList.remove('hidden');
    document.getElementById('studyActionsAfter').classList.add('hidden');
    updateSessionProgress();
}

function updateSessionProgress() {
    const total = sessionCards.length;
    const answered = sessionCorrect + sessionWrong;
    const pct = total ? Math.round((answered / total) * 100) : 0;
    document.getElementById('sessionProgressBar').style.width = pct + '%';
    document.getElementById('sessionCounter').textContent = `${sessionIndex + 1} / ${total}`;
}

document.getElementById('btnShowTranslation').addEventListener('click', () => {
    if (sessionIndex >= sessionCards.length) return;
    document.getElementById('cardTranslation').classList.remove('hidden');
    translationVisible = true;
    document.getElementById('studyActionsBefore').classList.add('hidden');
    document.getElementById('studyActionsAfter').classList.remove('hidden');
});

document.getElementById('btnKnow').addEventListener('click', () => handleAnswer(true));
document.getElementById('btnDontKnow').addEventListener('click', () => handleAnswer(false));

function handleAnswer(correct) {
    if (sessionIndex >= sessionCards.length) return;
    const originalCard = cards.find(c => c.id === sessionCards[sessionIndex].id);
    if (originalCard) {
        updateCardProgress(originalCard, correct);
        saveCards();
        sessionCards[sessionIndex] = { ...originalCard };

        // NEW: обновляем список «Сложные»
        if (correct) difficultIds.delete(originalCard.id);
        else difficultIds.add(originalCard.id);
        saveDifficult();
    }
    if (correct) sessionCorrect++; else sessionWrong++;
    sessionCardResults.push({
        id: sessionCards[sessionIndex].id, correct,
        word: originalCard ? originalCard.word : '',
        translation: originalCard ? originalCard.translation : ''
    });
    sessionIndex++;
    if (sessionIndex >= sessionCards.length) endSession();
    else showSessionCard();
}

function endSession() {
    document.getElementById('studySession').classList.add('hidden');
    document.getElementById('studyResult').classList.remove('hidden');
    document.getElementById('statTotal').textContent = sessionCards.length;
    document.getElementById('statCorrect').textContent = sessionCorrect;
    document.getElementById('statWrong').textContent = sessionWrong;

    if (sessionCorrect > 0 && sessionWrong === 0) {
        document.querySelector('#studyResult .big-emoji').textContent = '🏆';
        document.querySelector('#studyResult h2').textContent = 'Идеально!';
        document.querySelector('#studyResult p').textContent = 'Все ответы правильные. Так держать!';
    } else if (sessionCorrect > sessionWrong) {
        document.querySelector('#studyResult .big-emoji').textContent = '🎉';
        document.querySelector('#studyResult h2').textContent = 'Сессия завершена!';
        document.querySelector('#studyResult p').textContent = 'Хороший результат. Продолжайте практиковаться!';
    } else {
        document.querySelector('#studyResult .big-emoji').textContent = '💪';
        document.querySelector('#studyResult h2').textContent = 'Сессия завершена';
        document.querySelector('#studyResult p').textContent = 'Не сдавайтесь! Повторение — мать учения.';
    }
    renderCardsList();
    refreshStudySetup();
    renderAnalytics();
    renderDifficultList(); // NEW
}

document.getElementById('btnEndSession').addEventListener('click', () => {
    showConfirm('Завершить сессию?', 'Прогресс по текущей карточке не будет сохранён.', () => endSession());
});
document.getElementById('btnNewSession').addEventListener('click', () => {
    document.getElementById('studySetup').classList.remove('hidden');
    document.getElementById('studySession').classList.add('hidden');
    document.getElementById('studyResult').classList.add('hidden');
    refreshStudySetup();
});

// ============================================================
// DIFFICULT PANEL (NEW)
// ============================================================
function renderDifficultList() {
    const tbody = document.getElementById('difficultTableBody');
    const empty = document.getElementById('difficultEmptyState');
    const info = document.getElementById('difficultInfo');
    const clearBtn = document.getElementById('btnClearDifficult');
    if (!tbody) return;

    const search = (document.getElementById('difficultSearchInput').value || '').toLowerCase().trim();
    const tagFilter = document.getElementById('difficultTagFilter').value;

    // Подтягиваем актуальные карточки
    let items = cards.filter(c => difficultIds.has(c.id));

    if (items.length) {
        info.textContent = `В списке ${items.length} карточек. Нажмите «✓ Знаю», чтобы убрать карточку из списка.`;
        clearBtn.classList.remove('hidden');
    } else {
        info.textContent = 'Список пуст. Сюда попадают карточки, которые вы не знаете.';
        clearBtn.classList.add('hidden');
    }

    if (search) items = items.filter(c =>
        c.word.toLowerCase().includes(search) || c.translation.toLowerCase().includes(search)
    );
    if (tagFilter) items = items.filter(c => (c.tags || []).includes(tagFilter));

    items.sort((a, b) => (b.wrongCount || 0) - (a.wrongCount || 0));

    if (!items.length) {
        tbody.innerHTML = '';
        empty.classList.remove('hidden');
        if (difficultIds.size) {
            empty.querySelector('.emoji').textContent = '🔍';
            empty.lastChild.textContent = ' Ничего не найдено по фильтру.';
        } else {
            empty.querySelector('.emoji').textContent = '✨';
            empty.lastChild.textContent = ' Здесь пока пусто. Карточки, которые вы отметили как «Не знаю» на сессии, будут появляться здесь.';
        }
        return;
    }
    empty.classList.add('hidden');
    tbody.innerHTML = items.map(c => `
        <tr>
            <td class="word-cell">${escapeHtml(c.word)}</td>
            <td>${escapeHtml(c.translation)}</td>
            <td class="hide-mobile">${(c.tags || []).map(t => `<span class="tag-badge">${escapeHtml(t)}</span>`).join(' ')}</td>
            <td class="hide-mobile"><span class="difficult-badge">✗ ${c.wrongCount || 0}</span></td>
            <td class="hide-mobile text-muted" style="font-size:0.8rem;">${c.lastReviewedAt ? formatDate(c.lastReviewedAt) : '—'}</td>
            <td>
                <div class="difficult-row-actions">
                    <button class="btn btn-sm btn-know-difficult" data-id="${c.id}" title="Убрать из списка (я знаю)">✓ Знаю</button>
                    <button class="btn btn-sm btn-edit-difficult" data-id="${c.id}" title="Редактировать">✏️</button>
                    <button class="btn btn-sm btn-remove-difficult" data-id="${c.id}" title="Убрать из списка">🗑</button>
                </div>
            </td>
        </tr>
    `).join('');

    tbody.querySelectorAll('.btn-know-difficult, .btn-remove-difficult').forEach(btn => {
        btn.addEventListener('click', () => {
            difficultIds.delete(btn.dataset.id);
            saveDifficult();
            renderDifficultList();
            toast('Карточка убрана из списка сложных', 'success');
        });
    });
    tbody.querySelectorAll('.btn-edit-difficult').forEach(btn => {
        btn.addEventListener('click', () => openCardModal(btn.dataset.id));
    });
}

document.getElementById('difficultSearchInput').addEventListener('input', renderDifficultList);
document.getElementById('difficultTagFilter').addEventListener('change', renderDifficultList);

document.getElementById('btnClearDifficult').addEventListener('click', () => {
    if (!difficultIds.size) return;
    showConfirm(
        'Очистить список сложных?',
        `Будет убрано карточек: ${difficultIds.size}. Сами карточки останутся в словаре.`,
        () => {
            difficultIds.clear(); saveDifficult(); renderDifficultList();
            toast('Список очищен', 'success');
        }
    );
});

document.getElementById('btnStudyDifficult').addEventListener('click', () => {
    const ids = [...difficultIds];
    if (!ids.length) { toast('Список сложных пуст', 'warning'); return; }

    // Применяем фильтры поиска/тега, чтобы учить именно отфильтрованное
    const search = (document.getElementById('difficultSearchInput').value || '').toLowerCase().trim();
    const tagFilter = document.getElementById('difficultTagFilter').value;
    let toStudy = cards.filter(c => ids.includes(c.id));
    if (search) toStudy = toStudy.filter(c =>
        c.word.toLowerCase().includes(search) || c.translation.toLowerCase().includes(search)
    );
    if (tagFilter) toStudy = toStudy.filter(c => (c.tags || []).includes(tagFilter));

    if (!toStudy.length) { toast('Нет карточек по текущему фильтру', 'warning'); return; }

    // Сортируем: сначала «созревшие» для повторения, затем по числу ошибок
    const now = new Date().toISOString();
    toStudy.sort((a, b) => {
        const aDue = !a.nextReviewAt || a.nextReviewAt <= now;
        const bDue = !b.nextReviewAt || b.nextReviewAt <= now;
        if (aDue !== bDue) return aDue ? -1 : 1;
        return (b.wrongCount || 0) - (a.wrongCount || 0);
    });

    sessionDirection = document.getElementById('studyDirection').value || settings.direction || 'foreign-native';
    switchToPanel('study');
    beginSessionWithCards(toStudy);
});

// ============================================================
// IMPORT
// ============================================================
let importParsedRows = [];
let importFileName = '';
const dropzone = document.getElementById('dropzone');
const fileInput = document.getElementById('fileInput');

dropzone.addEventListener('click', () => fileInput.click());
dropzone.addEventListener('dragover', e => { e.preventDefault(); dropzone.classList.add('dragover'); });
dropzone.addEventListener('dragleave', () => dropzone.classList.remove('dragover'));
dropzone.addEventListener('drop', e => {
    e.preventDefault(); dropzone.classList.remove('dragover');
    const files = e.dataTransfer.files;
    if (files.length) handleImportFile(files[0]);
});
fileInput.addEventListener('change', () => {
    if (fileInput.files.length) handleImportFile(fileInput.files[0]);
});

function getFieldSep() {
    const val = document.getElementById('importFieldSep').value;
    return val === '\\t' ? '\t' : val;
}
function getTagSep() { return document.getElementById('importTagSep').value; }

function handleImportFile(file) {
    if (!file.name.endsWith('.txt') && !file.name.endsWith('.csv')) {
        toast('Пожалуйста, выберите .txt файл', 'error'); return;
    }
    if (file.size > 10 * 1024 * 1024) {
        toast('Файл слишком большой (максимум 10 МБ)', 'error'); return;
    }
    importFileName = file.name;
    const reader = new FileReader();
    reader.onload = e => parseImportText(e.target.result);
    reader.readAsText(file, 'UTF-8');
}

function parseImportText(text) {
    const fieldSep = getFieldSep();
    const tagSep = getTagSep();
    const lines = text.split(/\r?\n/);
    importParsedRows = [];
    const existingKeys = new Map();
    cards.forEach(c => {
        existingKeys.set(c.word.trim().toLowerCase() + '|' + c.translation.trim().toLowerCase(), c);
    });
    const limited = lines.slice(0, 10000);

    limited.forEach((raw, idx) => {
        const lineNum = idx + 1;
        if (raw.trim() === '') {
            importParsedRows.push({ lineNum, raw, type: 'empty', word: '', translation: '', tags: [], status: 'skip', message: 'Пустая строка' }); return;
        }
        if (raw.trim().startsWith('#')) {
            importParsedRows.push({ lineNum, raw, type: 'comment', word: '', translation: '', tags: [], status: 'skip', message: 'Комментарий' }); return;
        }
        const parts = raw.split(fieldSep);
        if (parts.length < 2) {
            importParsedRows.push({ lineNum, raw, type: 'error', word: parts[0] || '', translation: '', tags: [], status: 'error', message: 'Отсутствует разделитель или перевод' }); return;
        }
        const word = (parts[0] || '').trim();
        const translation = (parts[1] || '').trim();
        const tagsRaw = parts[2] ? parts[2].trim() : '';
        if (!word) {
            importParsedRows.push({ lineNum, raw, type: 'error', word, translation, tags: [], status: 'error', message: 'Пустое слово' }); return;
        }
        if (!translation) {
            importParsedRows.push({ lineNum, raw, type: 'error', word, translation, tags: [], status: 'error', message: 'Пустой перевод' }); return;
        }
        let tags = [];
        if (tagsRaw) tags = tagsRaw.split(tagSep).map(t => t.trim()).filter(Boolean);

        const key = word.toLowerCase() + '|' + translation.toLowerCase();
        const isDuplicate = existingKeys.has(key);
        const isDupInImport = importParsedRows.some(r => r.type !== 'skip' && r.word && r.translation &&
            r.word.toLowerCase() === word.toLowerCase() && r.translation.toLowerCase() === translation.toLowerCase());

        let status = 'ok', message = '';
        if (isDuplicate || isDupInImport) {
            status = 'warning';
            message = isDuplicate ? 'Дубликат (уже в словаре)' : 'Дубликат в файле';
        }
        importParsedRows.push({ lineNum, raw, type: 'data', word, translation, tags, status, message });
        if (!existingKeys.has(key)) existingKeys.set(key, null);
    });
    renderImportPreview();
}

function renderImportPreview() {
    const wrap = document.getElementById('importPreviewWrap');
    const tbody = document.getElementById('importPreviewBody');
    const countEl = document.getElementById('importPreviewCount');
    const reportWrap = document.getElementById('importReportWrap');
    reportWrap.classList.add('hidden'); reportWrap.innerHTML = '';
    if (!importParsedRows.length) { wrap.classList.add('hidden'); return; }

    const dataRows = importParsedRows.filter(r => r.type === 'data' && r.status !== 'skip');
    const okCount = dataRows.filter(r => r.status === 'ok').length;
    const warnCount = dataRows.filter(r => r.status === 'warning').length;
    const errCount = importParsedRows.filter(r => r.status === 'error').length;
    countEl.textContent = `(${okCount} готово, ${warnCount} предупр., ${errCount} ошибок)`;

    tbody.innerHTML = importParsedRows.map(r => {
        let rowClass = '', statusBadge = '';
        if (r.type === 'empty' || r.type === 'comment') {
            rowClass = 'row-' + r.type;
            statusBadge = `<span class="status-badge skip">${r.type === 'comment' ? 'коммент.' : 'пропуск'}</span>`;
        } else if (r.status === 'error') {
            rowClass = 'row-error'; statusBadge = '<span class="status-badge err">Ошибка</span>';
        } else if (r.status === 'warning') {
            rowClass = 'row-warning';
            statusBadge = `<span class="status-badge warn" title="${escapeHtml(r.message)}">Дубликат</span>`;
        } else {
            statusBadge = '<span class="status-badge ok">OK</span>';
        }
        return `<tr class="${rowClass}">
            <td>${r.lineNum}</td>
            <td>${escapeHtml(r.word || '—')}</td>
            <td>${escapeHtml(r.translation || '—')}</td>
            <td>${(r.tags || []).map(t => `<span class="tag-badge">${escapeHtml(t)}</span>`).join(' ')}</td>
            <td>${statusBadge}</td>
        </tr>`;
    }).join('');
    wrap.classList.remove('hidden');
}

document.getElementById('btnCancelImport').addEventListener('click', () => {
    document.getElementById('importPreviewWrap').classList.add('hidden');
    document.getElementById('importReportWrap').classList.add('hidden');
    importParsedRows = []; fileInput.value = '';
});

document.getElementById('btnDoImport').addEventListener('click', () => {
    const strategy = document.getElementById('importDupStrategy').value;
    const dataRows = importParsedRows.filter(r => r.type === 'data' && r.status !== 'skip');
    let added = 0, updated = 0, skipped = 0, errors = 0;
    const existingKeys = new Map();
    cards.forEach(c => {
        existingKeys.set(c.word.trim().toLowerCase() + '|' + c.translation.trim().toLowerCase(), c);
    });

    dataRows.forEach(r => {
        if (r.status === 'error') { errors++; return; }
        const key = r.word.toLowerCase() + '|' + r.translation.toLowerCase();
        const existing = existingKeys.get(key);
        if (existing) {
            if (strategy === 'skip') { skipped++; return; }
            else if (strategy === 'overwrite') {
                existing.tags = r.tags; existing.updatedAt = nowISO(); updated++;
            } else {
                cards.push({
                    id: uuid(), word: r.word, translation: r.translation, tags: r.tags,
                    createdAt: nowISO(), updatedAt: nowISO(),
                    repetitionLevel: 0, nextReviewAt: null, lastReviewedAt: null,
                    correctCount: 0, wrongCount: 0
                });
                added++;
            }
        } else {
            const newCard = {
                id: uuid(), word: r.word, translation: r.translation, tags: r.tags,
                createdAt: nowISO(), updatedAt: nowISO(),
                repetitionLevel: 0, nextReviewAt: null, lastReviewedAt: null,
                correctCount: 0, wrongCount: 0
            };
            cards.push(newCard);
            existingKeys.set(key, newCard);
            added++;
        }
    });

    saveCards(); rebuildKnownTags(); renderCardsList(); updateTagFilterSelects();

    const reportWrap = document.getElementById('importReportWrap');
    reportWrap.innerHTML = `
        <div class="import-report">
            <h3>✅ Импорт завершён</h3>
            <div class="report-grid">
                <div class="report-item"><div class="num" style="color:var(--success);">${added}</div><div class="lbl">Добавлено</div></div>
                <div class="report-item"><div class="num" style="color:var(--warning);">${updated}</div><div class="lbl">Обновлено</div></div>
                <div class="report-item"><div class="num" style="color:var(--text-muted);">${skipped}</div><div class="lbl">Пропущено</div></div>
                <div class="report-item"><div class="num" style="color:var(--danger);">${errors}</div><div class="lbl">Ошибок</div></div>
            </div>
        </div>`;
    reportWrap.classList.remove('hidden');
    document.getElementById('importPreviewWrap').classList.add('hidden');
    importParsedRows = []; fileInput.value = '';
    toast(`Импорт: +${added}, ~${updated}, пропущено ${skipped}, ошибок ${errors}`, 'success');
    renderAnalytics();
});

// ============================================================
// EXPORT
// ============================================================
document.getElementById('btnDoExport').addEventListener('click', () => {
    const scope = document.querySelector('input[name="exportScope"]:checked').value;
    const format = document.querySelector('input[name="exportFormat"]:checked').value;
    const fieldSep = document.getElementById('exportFieldSep').value === '\\t' ? '\t' : document.getElementById('exportFieldSep').value;
    const tagSep = document.getElementById('exportTagSep').value;

    let toExport = cards;
    if (scope === 'tag') {
        const tag = document.getElementById('exportTagSelect').value;
        if (!tag) { toast('Выберите тег для экспорта', 'warning'); return; }
        toExport = cards.filter(c => (c.tags || []).includes(tag));
    }
    if (!toExport.length) { toast('Нет карточек для экспорта', 'warning'); return; }

    const lines = ['# Экспорт словаря — ' + new Date().toLocaleString('ru-RU')];
    toExport.forEach(c => {
        const tagsStr = (c.tags || []).join(tagSep);
        if (format === 'extended') {
            lines.push([c.word, c.translation, tagsStr, c.repetitionLevel || 0,
                c.nextReviewAt || '', c.correctCount || 0, c.wrongCount || 0].join(fieldSep));
        } else {
            lines.push(tagsStr ? [c.word, c.translation, tagsStr].join(fieldSep) : [c.word, c.translation].join(fieldSep));
        }
    });

    const content = lines.join('\n');
    const blob = new Blob([content], { type: 'text/plain;charset=utf-8' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = 'flashcards_export_' + new Date().toISOString().slice(0, 10) + '.txt';
    document.body.appendChild(a); a.click(); document.body.removeChild(a);
    URL.revokeObjectURL(url);
    toast(`Экспортировано карточек: ${toExport.length}`, 'success');
});

// ============================================================
// TAGS PANEL
// ============================================================
function renderTagCloud() {
    const cloud = document.getElementById('tagCloud');
    const empty = document.getElementById('tagsEmptyState');
    const tagCounts = {};
    cards.forEach(c => (c.tags || []).forEach(t => { tagCounts[t] = (tagCounts[t] || 0) + 1; }));
    const tags = Object.entries(tagCounts).sort((a, b) => b[1] - a[1]);

    if (!tags.length) { cloud.innerHTML = ''; empty.classList.remove('hidden'); return; }
    empty.classList.add('hidden');

    cloud.innerHTML = tags.map(([tag, count]) =>
        `<span class="tag-item" data-tag="${escapeHtml(tag)}">
            ${escapeHtml(tag)} <span class="count">${count}</span>
            <span class="tag-actions">
                <button class="tag-rename" data-tag="${escapeHtml(tag)}" title="Переименовать">✏️</button>
                <button class="tag-delete" data-tag="${escapeHtml(tag)}" title="Удалить тег">🗑</button>
            </span>
        </span>`
    ).join('');

    cloud.querySelectorAll('.tag-item').forEach(el => {
        el.addEventListener('click', e => {
            if (e.target.closest('button')) return;
            switchToPanel('cards');
            document.getElementById('tagFilter').value = el.dataset.tag;
            renderCardsList();
        });
    });
    cloud.querySelectorAll('.tag-rename').forEach(btn => {
        btn.addEventListener('click', e => {
            e.stopPropagation();
            const oldTag = btn.dataset.tag;
            const newTag = prompt(`Переименовать тег «${oldTag}» в:`, oldTag);
            if (newTag && newTag.trim() && newTag.trim() !== oldTag) {
                const trimmed = newTag.trim();
                cards.forEach(c => {
                    if (c.tags) { const idx = c.tags.indexOf(oldTag); if (idx !== -1) c.tags[idx] = trimmed; }
                });
                saveCards(); rebuildKnownTags(); renderCardsList(); renderTagCloud(); renderDifficultList();
                toast(`Тег «${oldTag}» переименован в «${trimmed}»`, 'success');
            }
        });
    });
    cloud.querySelectorAll('.tag-delete').forEach(btn => {
        btn.addEventListener('click', e => {
            e.stopPropagation();
            const tag = btn.dataset.tag;
            const count = tagCounts[tag];
            showConfirm('Удалить тег?', `Тег «${tag}» будет удалён с ${count} карточек.`, () => {
                cards.forEach(c => { if (c.tags) c.tags = c.tags.filter(t => t !== tag); });
                saveCards(); rebuildKnownTags(); renderCardsList(); renderTagCloud(); renderDifficultList();
                toast(`Тег «${tag}» удалён`, 'success');
            });
        });
    });
}

// ============================================================
// ANALYTICS
// ============================================================
function renderAnalytics() {
    const grid = document.getElementById('analyticsGrid');
    if (!grid) return;
    const now = new Date();
    const nowISOStr = now.toISOString();

    const total = cards.length;
    const learned = cards.filter(c => (c.repetitionLevel || 0) >= 3).length;
    const due = cards.filter(c => !c.nextReviewAt || c.nextReviewAt <= nowISOStr).length;
    const overdue = cards.filter(c => c.nextReviewAt && c.nextReviewAt < nowISOStr).length;

    const levels = [0, 0, 0, 0, 0];
    cards.forEach(c => { levels[Math.min(c.repetitionLevel || 0, 4)]++; });
    const maxLevel = Math.max(...levels, 1);
    const levelNames = ['0 — новичок', '1 — знакомство', '2 — узнавание', '3 — уверенно', '4 — мастер'];
    const levelColors = ['#d0d7de', '#ffb74d', '#81c784', '#4caf50', '#2e7d32'];

    const difficult = [...cards].filter(c => (c.wrongCount || 0) > 0)
        .sort((a, b) => (b.wrongCount || 0) - (a.wrongCount || 0)).slice(0, 5);

    const dayNames = ['Вс', 'Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб'];
    const activity = [];
    for (let i = 6; i >= 0; i--) {
        const d = new Date(); d.setDate(d.getDate() - i);
        const dayStart = new Date(d.getFullYear(), d.getMonth(), d.getDate()).toISOString();
        const dayEnd = new Date(d.getFullYear(), d.getMonth(), d.getDate() + 1).toISOString();
        const count = cards.filter(c => c.lastReviewedAt && c.lastReviewedAt >= dayStart && c.lastReviewedAt < dayEnd).length;
        activity.push({ label: dayNames[d.getDay()], count });
    }
    const maxActivity = Math.max(...activity.map(a => a.count), 1);

    const tagCounts = {};
    cards.forEach(c => (c.tags || []).forEach(t => { tagCounts[t] = (tagCounts[t] || 0) + 1; }));
    const topTags = Object.entries(tagCounts).sort((a, b) => b[1] - a[1]).slice(0, 10);
    const maxTagCount = Math.max(...topTags.map(t => t[1]), 1);

    grid.innerHTML = `
        <div class="analytics-card"><h3>Всего карточек</h3><div class="analytics-big">${total}</div><div class="analytics-sub">в вашем словаре</div></div>
        <div class="analytics-card"><h3>Изучено (ур. 3+)</h3><div class="analytics-big" style="color:var(--success);">${learned}</div><div class="analytics-sub">${total ? Math.round(learned / total * 100) : 0}% от всех</div></div>
        <div class="analytics-card"><h3>К повторению</h3><div class="analytics-big" style="color:var(--warning);">${due}</div><div class="analytics-sub">готовы сейчас</div></div>
        <div class="analytics-card"><h3>Просрочено</h3><div class="analytics-big" style="color:var(--danger);">${overdue}</div><div class="analytics-sub">ждут повторения</div></div>

        <div class="analytics-card analytics-full">
            <h3>Распределение по уровням повторения</h3>
            <div class="level-bars">
                ${levels.map((count, i) => `
                    <div class="level-bar-row">
                        <span class="lvl-label">${levelNames[i]}</span>
                        <div class="level-bar-track"><div class="level-bar-fill" style="width:${count / maxLevel * 100}%; background:${levelColors[i]};"></div></div>
                        <span class="lvl-count">${count} шт.</span>
                    </div>
                `).join('')}
            </div>
        </div>

        <div class="analytics-card analytics-full">
            <h3>Топ-5 самых сложных карточек</h3>
            ${difficult.length ? `
                <div class="difficult-list">
                    ${difficult.map(c => `
                        <div class="difficult-item">
                            <div>
                                <div class="di-word">${escapeHtml(c.word)}</div>
                                <div class="di-trans">${escapeHtml(c.translation)}</div>
                            </div>
                            <div class="di-errors">✗ ${c.wrongCount || 0} ошибок</div>
                        </div>
                    `).join('')}
                </div>` : '<div class="text-muted" style="font-size:0.9rem;">Пока нет карточек с ошибками. Отличный результат!</div>'}
        </div>

        <div class="analytics-card analytics-full">
            <h3>Активность за последние 7 дней</h3>
            <div class="activity-bars">
                ${activity.map(a => `
                    <div class="activity-bar-col">
                        <span class="ab-value">${a.count || ''}</span>
                        <div class="activity-bar" style="height:${a.count / maxActivity * 100}%; ${a.count === 0 ? 'background:#eef0f2;' : ''}"></div>
                        <span class="ab-label">${a.label}</span>
                    </div>
                `).join('')}
            </div>
        </div>

        <div class="analytics-card analytics-full">
            <h3>Распределение по тегам (топ-10)</h3>
            ${topTags.length ? `
                <div class="tag-dist-list">
                    ${topTags.map(([tag, count]) => `
                        <div class="tag-dist-row">
                            <span class="td-name" title="${escapeHtml(tag)}">${escapeHtml(tag)}</span>
                            <div class="td-track"><div class="td-fill" style="width:${count / maxTagCount * 100}%;"></div></div>
                            <span class="td-count">${count}</span>
                        </div>
                    `).join('')}
                </div>` : '<div class="text-muted" style="font-size:0.9rem;">Тегов пока нет.</div>'}
        </div>
    `;
}

// ============================================================
// SETTINGS
// ============================================================
document.getElementById('settingsDirection').addEventListener('change', function() {
    settings.direction = this.value; saveSettings();
    document.getElementById('studyDirection').value = this.value;
    toast('Настройка сохранена', 'success');
});
document.getElementById('settingsIntervals').addEventListener('change', function() {
    const val = this.value.split(',').map(s => parseInt(s.trim())).filter(n => !isNaN(n) && n > 0);
    if (val.length) { settings.intervals = val; saveSettings(); toast('Интервалы сохранены', 'success'); }
    else { toast('Некорректные интервалы', 'error'); this.value = settings.intervals.join(', '); }
});
document.getElementById('btnClearAllData').addEventListener('click', () => {
    showConfirm(
        'Очистить все данные?',
        'Все карточки, теги и настройки будут удалены без возможности восстановления.',
        () => {
            localStorage.removeItem(STORAGE_KEYS.CARDS);
            localStorage.removeItem(STORAGE_KEYS.SETTINGS);
            localStorage.removeItem(STORAGE_KEYS.TAGS);
            localStorage.removeItem(STORAGE_KEYS.DIFFICULT); // NEW
            cards = []; knownTags = []; difficultIds.clear(); // NEW
            selectedCardIds.clear();
            settings = {
                direction: 'foreign-native',
                intervals: [4, 24, 72, 168, 720],
                importFieldSep: '|', importTagSep: ',',
                exportFieldSep: '|', exportTagSep: ',', exportFormat: 'simple'
            };
            saveSettings(); saveDifficult();
            renderCardsList(); updateTagFilterSelects();
            renderTagCloud(); renderAnalytics(); renderDifficultList();
            toast('Все данные удалены', 'success');
        }
    );
});

// ============================================================
// INIT
// ============================================================
function init() {
    document.getElementById('studyDirection').value = settings.direction || 'foreign-native';
    document.getElementById('settingsDirection').value = settings.direction || 'foreign-native';
    document.getElementById('settingsIntervals').value = (settings.intervals || [4, 24, 72, 168, 720]).join(', ');

    rebuildKnownTags();
    renderCardsList();
    updateTagFilterSelects();
    refreshStudySetup();
    renderAnalytics();
    renderDifficultList(); // NEW
}
init();
</script>
</body>
</html>
