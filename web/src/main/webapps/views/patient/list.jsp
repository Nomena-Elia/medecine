<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="java.util.List" %>
<%@ page import="main.java.model.PatientModel" %>
<%@ page import="main.java.utils.HtmlUtils" %>
<%!
    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("dd/MM/yyyy");
%>
<%
    List<PatientModel> patients = (List<PatientModel>) request.getAttribute("list");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Patients</title>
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
        .page-content { width: 100%; max-width: 1500px; min-width: 0; margin: 0 auto; padding: clamp(1.5rem, 3.2vw, 3.25rem); }
        .heading { display: flex; align-items: center; justify-content: space-between; gap: 1.5rem; margin-bottom: 2rem; }
        .eyebrow { margin: 0 0 .55rem; color: var(--blue); font-size: .72rem; font-weight: 750; letter-spacing: .12em; }
        h1 { margin: 0; font-size: clamp(1.7rem, 2.3vw, 2.25rem); letter-spacing: -.045em; }
        .page-description { margin: .55rem 0 0; color: var(--muted); font-size: .96rem; }
        .table-card { overflow: hidden; border: 1px solid var(--line); border-radius: 1rem; background: #fff; box-shadow: 0 10px 30px rgb(26 39 70 / 5%); }
        .table-toolbar { display: flex; align-items: center; justify-content: space-between; padding: 1.25rem 1.5rem; border-bottom: 1px solid var(--line); }
        .table-toolbar h2 { margin: 0; font-size: 1rem; }
        .table-toolbar p { margin: .3rem 0 0; color: var(--muted); font-size: .82rem; }
        .table-container { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; text-align: left; white-space: nowrap; }
        th, td { padding: .95rem 1rem; border-bottom: 1px solid #edf0f5; vertical-align: middle; }
        th { background: #fafbfe; color: #69758b; font-size: .72rem; font-weight: 700; letter-spacing: .04em; text-transform: uppercase; }
        td { color: #3b465b; font-size: .87rem; }
        tbody tr:last-child td { border-bottom: 0; }
        tbody tr:hover { background: #fafbff; }
        .empty { padding: 2.5rem 1.5rem; color: var(--muted); text-align: center; }
        .button { display: inline-flex; align-items: center; justify-content: center; gap: .4rem; padding: .72rem 1rem; border: 0; border-radius: .62rem; background: var(--blue); color: #fff; font: inherit; font-size: .86rem; font-weight: 650; text-decoration: none; cursor: pointer; white-space: nowrap; transition: background .15s ease, transform .15s ease; }
        .button:hover { background: var(--blue-dark); transform: translateY(-1px); }
        .button-secondary { background: #667085; }
        .button-secondary:hover { background: #525d70; }
        .button-outline { border: 1px solid #dfe4ee; background: #fff; color: #35415a; }
        .button-outline:hover { background: #f5f7fb; color: #26334c; }
        .button-danger { background: #fff1f0; color: #b42318; }
        .button-danger:hover { background: #ffe2df; }
        .actions { display: flex; flex-wrap: wrap; gap: .4rem; }
        .actions .button { padding: .52rem .68rem; font-size: .77rem; }
        .inline-form { display: inline; }
        .error { margin: 0 0 1.25rem; padding: .9rem 1rem; border: 1px solid #f1b6b2; border-radius: .7rem; background: #fff4f2; color: #b42318; }
        @media (max-width: 900px) {
            .app-shell { grid-template-columns: 220px minmax(0, 1fr); }
            .page-content { padding: 1.75rem; }
        }
        @media (max-width: 700px) {
            .app-shell { display: block; }
            .sidebar { position: static; height: auto; gap: 1.2rem; padding: 1rem 1.15rem; }
            .sidebar-section { display: flex; align-items: center; gap: .8rem; }
            .sidebar-caption { margin: 0; white-space: nowrap; }
            .sidebar-link { padding: .65rem .75rem; }
            .page-content { padding: 1.4rem 1rem; }
            .heading { align-items: flex-start; flex-direction: column; margin-bottom: 1.4rem; }
            .table-toolbar { padding: 1rem; }
            th, td { padding: .8rem; }
        }
    </style>
</head>
<body>
<div class="app-shell">
    <%@ include file="../parts/sidebar.jsp" %>
    <main class="page-content">
        <header class="heading">
            <div>
                <p class="eyebrow">ESPACE PATIENTS</p>
                <h1>Liste des patients</h1>
                <p class="page-description">Retrouvez et gérez les dossiers de vos patients.</p>
            </div>
            <a class="button" href="<%= application.getContextPath() %>/form">
                <span aria-hidden="true">+</span> Ajouter un patient
            </a>
        </header>

        <% if (error != null && !error.isEmpty()) { %>
        <p class="error" role="alert"><%= HtmlUtils.escapeHtml(error) %></p>
        <% } %>

        <section class="table-card" aria-label="Dossiers des patients">
            <div class="table-toolbar">
                <div>
                    <h2>Vos patients</h2>
                    <p><%= patients == null ? 0 : patients.size() %> dossier(s) enregistré(s)</p>
                </div>
            </div>
            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th scope="col">ID</th>
                        <th scope="col">Nom</th>
                        <th scope="col">Prénom</th>
                        <th scope="col">Sexe</th>
                        <th scope="col">Date de naissance</th>
                        <th scope="col">Situation matrimoniale</th>
                        <th scope="col">Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <% if (patients == null || patients.isEmpty()) { %>
                    <tr>
                        <td class="empty" colspan="7">Aucun patient à afficher.</td>
                    </tr>
                    <% } else {
                        for (PatientModel patient : patients) {
                    %>
                    <tr>
                        <td><%= HtmlUtils.escapeHtml(patient.getId()) %></td>
                        <td><%= HtmlUtils.escapeHtml(patient.getNom()) %></td>
                        <td><%= HtmlUtils.escapeHtml(patient.getPrenom()) %></td>
                        <td><%= HtmlUtils.escapeHtml(patient.getSexe() == null ? null : patient.getSexe().getLabel()) %></td>
                        <td><%= patient.getDateNaissance() == null ? "" : HtmlUtils.escapeHtml(patient.getDateNaissance().format(DATE_FORMATTER)) %></td>
                        <td><%= HtmlUtils.escapeHtml(patient.getSituationMatrimoniale() == null
                                ? null : patient.getSituationMatrimoniale().getLabel()) %></td>
                        <td>
                            <div class="actions">
                                <a class="button button-secondary" href="<%= application.getContextPath() %>/patients/fiche/<%= patient.getId() %>">Détail</a>
                                <a class="button button-outline" href="<%= application.getContextPath() %>/form/<%= patient.getId() %>">Modifier</a>
                                <form class="inline-form" method="post" action="<%= application.getContextPath() %>/patient/delete/<%= patient.getId() %>"
                                      onsubmit="return confirm('Supprimer ce patient ?');">
                                    <button class="button button-danger" type="submit">Supprimer</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                    <%  }
                    } %>
                    </tbody>
                </table>
            </div>
        </section>
    </main>
</div>
</body>
</html>
