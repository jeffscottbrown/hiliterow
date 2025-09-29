<table<g:if test="${pageScope['class']}"> class="${pageScope['class']}"</g:if>>
    <thead>
    <tr>
        <g:each in="${domainProperties}" var="p" status="i">
            <g:sortableColumn property="${p.property}" title="${p.label}" />
        </g:each>
    </tr>
    </thead>
    <tbody>
    <g:each in="${collection}" var="bean" status="i">
        <tr class="${(i % 2) == 0 ? 'even' : 'odd'} clickable-row" data-href="${createLink(action: 'show', resource:bean)}">
            <g:each in="${domainProperties}" var="p">
                <td><f:display bean="${bean}" property="${p.property}" displayStyle="${displayStyle?:'table'}" theme="${theme}"/></td>
            </g:each>
        </tr>
    </g:each>
    </tbody>
</table>
<script>
    document.addEventListener("DOMContentLoaded", () => {
        document.querySelectorAll("tr.clickable-row").forEach(row => {
            row.addEventListener("click", () => {
                window.location.href = row.dataset.href;
            });
        });
    });
</script>