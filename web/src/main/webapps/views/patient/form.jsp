<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="main.java.model.PatientModel" %>
<%@ page import="main.java.model.SexeModel" %>
<%@ page import="main.java.model.SituationMatrimonialeModel" %>
<%@ page import="main.java.utils.HtmlUtils" %>
<%
    PatientModel patient = (PatientModel) request.getAttribute("patient");
    PatientModel input = (PatientModel) request.getAttribute("input");
    PatientModel values = input != null ? input : patient;
    Map<String, String> errors = (Map<String, String>) request.getAttribute("errors");
    List<SexeModel> sexes = (List<SexeModel>) request.getAttribute("sexes");
    List<SituationMatrimonialeModel> situations =
            (List<SituationMatrimonialeModel>) request.getAttribute("situations");
    boolean editing = patient != null && patient.getId() != null;
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><%= editing ? "Modifier un patient" : "Nouveau patient" %></title>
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
        .card { max-width: 820px; padding: clamp(1.25rem, 3vw, 2rem); border: 1px solid var(--line); border-radius: 1rem; background: #fff; box-shadow: 0 10px 30px rgb(26 39 70 / 5%); }
        .form-grid { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 1.2rem 1.35rem; }
        .field { min-width: 0; }
        label { display: block; margin-bottom: .48rem; color: #364158; font-size: .87rem; font-weight: 650; }
        input, select { width: 100%; min-height: 2.85rem; padding: .72rem .8rem; border: 1px solid #d8deea; border-radius: .62rem; background: #fff; color: inherit; font: inherit; font-size: .9rem; transition: border-color .15s ease, box-shadow .15s ease; }
        input:focus, select:focus { border-color: #7790f5; outline: 0; box-shadow: 0 0 0 3px rgb(66 99 235 / 13%); }
        .invalid { border-color: #d92d20; }
        .field-error, .error-summary { color: #b42318; }
        .field-error { display: block; margin-top: .4rem; font-size: .8rem; }
        .error-summary { margin: 0 0 1.25rem; padding: .9rem 1rem; border: 1px solid #f1b6b2; border-radius: .7rem; background: #fff4f2; }
        .error-summary p { margin: 0 0 .5rem; }
        .error-summary ul { margin: 0; padding-left: 1.2rem; }
        .field-hint { display: block; margin-top: .4rem; color: var(--muted); font-size: .79rem; }
        .actions { display: flex; flex-wrap: wrap; gap: .65rem; margin-top: 1.65rem; }
        .button { display: inline-flex; align-items: center; justify-content: center; padding: .76rem 1.05rem; border: 0; border-radius: .62rem; background: var(--blue); color: #fff; font: inherit; font-size: .87rem; font-weight: 650; text-decoration: none; cursor: pointer; transition: background .15s ease, transform .15s ease; }
        .button:hover { background: var(--blue-dark); transform: translateY(-1px); }
        .button-secondary { background: #eef1f7; color: #47536a; }
        .button-secondary:hover { background: #e2e7f0; }
        @media (max-width: 900px) { .app-shell { grid-template-columns: 220px minmax(0, 1fr); } .page-content { padding: 1.75rem; } }
        @media (max-width: 700px) {
            .app-shell { display: block; }
            .sidebar { position: static; height: auto; gap: 1.2rem; padding: 1rem 1.15rem; }
            .sidebar-section { display: flex; align-items: center; gap: .8rem; }
            .sidebar-caption { margin: 0; white-space: nowrap; }
            .sidebar-link { padding: .65rem .75rem; }
            .page-content { padding: 1.4rem 1rem; }
            .page-description { margin-bottom: 1.25rem; }
        }
        @media (max-width: 520px) { .form-grid { grid-template-columns: 1fr; gap: 1rem; } .actions > * { flex: 1 1 100%; } .actions .button { width: 100%; } }
    </style>
</head>
<body>
<div class="app-shell">
    <%@ include file="../parts/sidebar.jsp" %>
    <main class="page-content">
        <p class="eyebrow">ESPACE PATIENTS</p>
        <h1 id="page-title"><%= editing ? "Modifier le patient" : "Enregistrer un patient" %></h1>
        <p class="page-description"><%= editing ? "Mettez à jour les informations du dossier." : "Complétez les informations pour créer un nouveau dossier." %></p>

        <section class="card" aria-labelledby="page-title">
            <% if (errors != null && !errors.isEmpty()) { %>
            <div class="error-summary" role="alert" aria-live="polite">
                <p>Le formulaire contient des erreurs. Corrigez les champs signalés :</p>
                <ul>
                    <% for (String message : errors.values()) { %>
                    <li><%= HtmlUtils.escapeHtml(message) %></li>
                    <% } %>
                </ul>
            </div>
            <% } %>

            <form method="post" action="<%= application.getContextPath() %>/patients">
                <% if (editing) { %>
                <input type="hidden" name="patient.id" value="<%= HtmlUtils.escapeHtml(patient.getId()) %>">
                <% } %>

                <div class="form-grid">
                    <div class="field">
                <label for="nom">Nom</label>
                <input type="text" id="nom" name="patient.nom"
                       value="<%= HtmlUtils.escapeHtml(values == null ? null : values.getNom()) %>"
                       <%= errors != null && errors.containsKey("nom") ? "aria-invalid=\"true\" aria-describedby=\"nom-error\" class=\"invalid\"" : "" %>>
                <% if (errors != null && errors.containsKey("nom")) { %>
                <small class="field-error" id="nom-error"><%= HtmlUtils.escapeHtml(errors.get("nom")) %></small>
                <% } %>
            </div>

                    <div class="field">
                <label for="prenom">Prénom</label>
                <input type="text" id="prenom" name="patient.prenom"
                       value="<%= HtmlUtils.escapeHtml(values == null ? null : values.getPrenom()) %>"
                       <%= errors != null && errors.containsKey("prenom") ? "aria-invalid=\"true\" aria-describedby=\"prenom-error\" class=\"invalid\"" : "" %>>
                <% if (errors != null && errors.containsKey("prenom")) { %>
                <small class="field-error" id="prenom-error"><%= HtmlUtils.escapeHtml(errors.get("prenom")) %></small>
                <% } %>
            </div>

                    <div class="field">
                <label for="sexe">Sexe</label>
                <select id="sexe" name="patient.sexe.id"
                        <%= errors != null && errors.containsKey("sexe") ? "aria-invalid=\"true\" aria-describedby=\"sexe-error\" class=\"invalid\"" : "" %>>
                    <option value="">Choisir un sexe</option>
                    <% if (sexes != null) {
                        for (SexeModel sexe : sexes) {
                            boolean selected = values != null && values.getSexe() != null
                                    && values.getSexe().getId() != null
                                    && values.getSexe().getId().equals(sexe.getId());
                    %>
                    <option value="<%= HtmlUtils.escapeHtml(sexe.getId()) %>" <%= selected ? "selected" : "" %>><%= HtmlUtils.escapeHtml(sexe.getLabel()) %></option>
                    <%  }
                    } %>
                </select>
                <% if (errors != null && errors.containsKey("sexe")) { %>
                <small class="field-error" id="sexe-error"><%= HtmlUtils.escapeHtml(errors.get("sexe")) %></small>
                <% } %>
                <% if (sexes == null || sexes.isEmpty()) { %>
                <small>Aucun sexe disponible.</small>
                <% } %>
            </div>

                    <div class="field">
                <label for="dateNaissance">Date de naissance</label>
                <input type="date" id="dateNaissance" name="patient.dateNaissance"
                       value="<%= values == null || values.getDateNaissance() == null ? "" : values.getDateNaissance() %>"
                       <%= errors != null && errors.containsKey("date_naissance") ? "aria-invalid=\"true\" aria-describedby=\"dateNaissance-error\" class=\"invalid\"" : "" %>>
                <% if (errors != null && errors.containsKey("date_naissance")) { %>
                <small class="field-error" id="dateNaissance-error"><%= HtmlUtils.escapeHtml(errors.get("date_naissance")) %></small>
                <% } %>
            </div>

                    <div class="field">
                <label for="situation">Situation matrimoniale</label>
                <select id="situation" name="patient.situationMatrimoniale.id"
                        <%= errors != null && errors.containsKey("situation") ? "aria-invalid=\"true\" aria-describedby=\"situation-error\" class=\"invalid\"" : "" %>>
                    <option value="">Choisir une situation</option>
                    <% if (situations != null) {
                        for (SituationMatrimonialeModel situation : situations) {
                            boolean selected = values != null && values.getSituationMatrimoniale() != null
                                    && values.getSituationMatrimoniale().getId() != null
                                    && values.getSituationMatrimoniale().getId().equals(situation.getId());
                    %>
                    <option value="<%= HtmlUtils.escapeHtml(situation.getId()) %>" <%= selected ? "selected" : "" %>><%= HtmlUtils.escapeHtml(situation.getLabel()) %></option>
                    <%  }
                    } %>
                </select>
                <% if (errors != null && errors.containsKey("situation")) { %>
                <small class="field-error" id="situation-error"><%= HtmlUtils.escapeHtml(errors.get("situation")) %></small>
                <% } %>
                <% if (situations == null || situations.isEmpty()) { %>
                <small>Aucune situation matrimoniale disponible.</small>
                <% } %>
            </div>

                </div>
                <div class="actions">
                    <button class="button" type="submit"><%= editing ? "Enregistrer les modifications" : "Créer le patient" %></button>
                    <a class="button button-secondary" href="<%= application.getContextPath() %>/list">Annuler</a>
                </div>
            </form>
        </section>
    </main>
</div>
</body>
</html>
