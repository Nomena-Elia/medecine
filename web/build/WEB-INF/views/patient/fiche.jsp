<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="main.java.model.PatientModel" %>
<%@ page import="main.java.utils.HtmlUtils" %>
<%!
    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("dd/MM/yyyy");
%>
<%
    PatientModel patient = (PatientModel) request.getAttribute("patient");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Fiche patient</title>
    <style>
        :root { color-scheme: light; --ink: #172033; --muted: #718096; --line: #e7ebf2; --blue: #4263eb; --blue-dark: #3451cf; }
        * { box-sizing: border-box; }
        body { margin: 0; background: #f4f6fb; color: var(--ink); font-family: Inter, "Segoe UI", Arial, sans-serif; }
        .app-shell { display: grid; grid-template-columns: 258px minmax(0, 1fr); min-height: 100vh; }
        .sidebar { position: sticky; top: 0; display: flex; flex-direction: column; gap: 3rem; height: 100vh; padding: 1.8rem 1.15rem; background: #111a2e; color: #fff; }
        .sidebar-brand { display: flex; align-items: center; gap: .8rem; color: inherit; text-decoration: none; }
        .brand-mark { display: grid; width: 2.65rem; height: 2.65rem; place-items: center; border-radius: .85rem; background: #4263eb; }
        .brand-mark svg { width: 1.45rem; height: 1.45rem; }
        .brand-name { font-size: 1.1rem; font-weight: 750; letter-spacing: -.03em; }
        .brand-name span { display: block; margin-top: .18rem; color: #9ba8c0; font-size: .72rem; font-weight: 500; letter-spacing: .02em; }
        .sidebar-caption { margin: 0 0 .75rem .7rem; color: #8491aa; font-size: .67rem; font-weight: 700; letter-spacing: .13em; }
        .sidebar-link { display: flex; align-items: center; gap: .8rem; padding: .85rem .75rem; border-radius: .7rem; background: #243453; color: #fff; font-size: .91rem; font-weight: 600; text-decoration: none; }
        .sidebar-link svg { width: 1.2rem; height: 1.2rem; color: #a9bcff; }
        .sidebar-link:hover { background: #2b3d62; }
        .page-content { width: 100%; max-width: 1100px; min-width: 0; margin: 0 auto; padding: clamp(1.5rem, 3.2vw, 3.25rem); }
        .eyebrow { margin: 0 0 .55rem; color: var(--blue); font-size: .72rem; font-weight: 750; letter-spacing: .12em; }
        h1 { margin: 0; font-size: clamp(1.7rem, 2.3vw, 2.25rem); letter-spacing: -.045em; }
        .page-description { margin: .55rem 0 1.8rem; color: var(--muted); font-size: .96rem; }
        .card { max-width: 900px; padding: clamp(1.25rem, 3vw, 2rem); border: 1px solid var(--line); border-radius: 1rem; background: #fff; box-shadow: 0 10px 30px rgb(26 39 70 / 5%); }
        .patient-details { display: grid; grid-template-columns: minmax(0, 1fr) 190px; gap: 2rem; align-items: start; }
        dl { display: grid; grid-template-columns: minmax(12rem, 1fr) 2fr; margin: 0; }
        dt, dd { min-width: 0; margin: 0; padding: .9rem .75rem; border-bottom: 1px solid #edf0f5; }
        dt { color: #69758b; font-size: .78rem; font-weight: 700; }
        dd { color: #3b465b; font-size: .9rem; }
        .qrcode { display: grid; min-height: 190px; place-items: center; padding: 1rem; border: 1px solid var(--line); border-radius: .8rem; background: #fafbfe; }
        .qrcode img { display: block; width: 100%; max-width: 160px; height: auto; }
        .actions { display: flex; flex-wrap: wrap; gap: .65rem; margin-top: 1.65rem; }
        .actions form { margin: 0; }
        .button { display: inline-flex; align-items: center; justify-content: center; padding: .76rem 1.05rem; border: 0; border-radius: .62rem; background: var(--blue); color: #fff; font: inherit; font-size: .87rem; font-weight: 650; text-decoration: none; cursor: pointer; transition: background .15s ease, transform .15s ease; }
        .button:hover { background: var(--blue-dark); transform: translateY(-1px); }
        .button-secondary { background: #eef1f7; color: #47536a; }
        .button-secondary:hover { background: #e2e7f0; }
        .button-danger { background: #fff1f0; color: #b42318; }
        .button-danger:hover { background: #ffe2df; }
        .not-found { margin: 0; padding: .9rem 1rem; border: 1px solid #f1b6b2; border-radius: .7rem; background: #fff4f2; color: #b42318; }
        @media (max-width: 900px) {
            .app-shell { grid-template-columns: 220px minmax(0, 1fr); }
            .page-content { padding: 1.75rem; }
            .patient-details { grid-template-columns: 1fr; }
            .qrcode { justify-self: start; }
        }
        @media (max-width: 700px) {
            .app-shell { display: block; }
            .sidebar { position: static; height: auto; gap: 1.2rem; padding: 1rem 1.15rem; }
            .sidebar-section { display: flex; align-items: center; gap: .8rem; }
            .sidebar-caption { margin: 0; white-space: nowrap; }
            .sidebar-link { padding: .65rem .75rem; }
            .page-content { padding: 1.4rem 1rem; }
            .page-description { margin-bottom: 1.25rem; }
        }
        @media (max-width: 520px) {
            .patient-details { grid-template-columns: 1fr; gap: 1.25rem; }
            dl { grid-template-columns: 1fr; }
            dt { padding-bottom: .25rem; border-bottom: 0; }
            dd { padding-top: .25rem; }
            .qrcode { min-height: 0; justify-self: start; }
            .qrcode img { max-width: 140px; }
            .actions > * { flex: 1 1 100%; }
            .actions .button { width: 100%; }
        }
    </style>
</head>
<body>
<div class="app-shell">
    <%@ include file="../parts/sidebar.jsp" %>
    <main class="page-content">
        <p class="eyebrow">ESPACE PATIENTS</p>
        <h1 id="page-title">Fiche patient</h1>
        <p class="page-description">Consultez les informations du dossier patient.</p>

        <section class="card" aria-labelledby="page-title">
            <% if (patient == null) { %>
            <p class="not-found" role="alert">Le patient demandé n'existe pas.</p>
            <% } else { %>
            <div class="patient-details">
                <dl>
                    <dt>Identifiant</dt>
                    <dd><%= HtmlUtils.escapeHtml(patient.getId()) %></dd>
                    <dt>Nom</dt>
                    <dd><%= HtmlUtils.escapeHtml(patient.getNom()) %></dd>
                    <dt>Prénom</dt>
                    <dd><%= HtmlUtils.escapeHtml(patient.getPrenom()) %></dd>
                    <dt>Sexe</dt>
                    <dd><%= HtmlUtils.escapeHtml(patient.getSexe() == null ? null : patient.getSexe().getLabel()) %></dd>
                    <dt>Date de naissance</dt>
                    <dd><%= patient.getDateNaissance() == null ? "" : HtmlUtils.escapeHtml(patient.getDateNaissance().format(DATE_FORMATTER)) %></dd>
                    <dt>Situation matrimoniale</dt>
                    <dd><%= HtmlUtils.escapeHtml(patient.getSituationMatrimoniale() == null
                            ? null : patient.getSituationMatrimoniale().getLabel()) %></dd>
                </dl>
                <div class="qrcode">
                    <img src="<%= patient.qrCodePath() %>" alt="QR code du patient">
                </div>
            </div>
            <div class="actions">
                <a class="button button-secondary" href="<%= application.getContextPath() %>/list">Retour à la liste</a>
                <a class="button" href="<%= application.getContextPath() %>/form/<%= patient.getId() %>">Modifier</a>
                <form method="post" action="<%= application.getContextPath() %>/patient/delete/<%= patient.getId() %>"
                      onsubmit="return confirm('Supprimer ce patient ?');">
                    <button class="button button-danger" type="submit">Supprimer</button>
                </form>
            </div>
            <% } %>
            <% if (patient == null) { %>
            <div class="actions">
                <a class="button button-secondary" href="<%= application.getContextPath() %>/list">Retour à la liste</a>
            </div>
            <% } %>
        </section>
    </main>
</div>
</body>
</html>
