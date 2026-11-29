<div class="c-calendar__empty">
    {% if q.qhasobject or q.qongoing_date or q.qs %}
        <p>
            {% if q.qs %}
                {_ You searched for _} <i>"{{ q.qs }}"</i>.
            {% endif %}

            {% if q.qhasobject %}
                {_ You filtered on _} <strong class="c-keyword-list__item">{{ q.qhasobject.title }}</strong>.
            {% endif %}

            {% if q.qongoing_date %}
                {% if q.qhasobject or q.qs %}And you picked{% else %}You picked{% endif %} <strong class="c-keyword-list__item">{{ q.qongoing_date|date:"d-m-Y" }}</strong>.
            {% endif %}

            {_ But sadly there are no events 🥺, know something? Mail it to: _} <a href="mailto:events@queer-kalender.nl">events@queer-kalender.nl</a>.<br><br> <a href="{% url home %}">{_ Start with a fresh overview of all the events _}.</a>
        </p>
    {% else %}
        <p>
            {_ Sadly there are no events 🥺, know something? Mail it to: _} <a href="mailto:events@queer-kalender.nl">events@queer-kalender.nl</a>.<br><br> <a href="{% url home %}">{_ Start with a fresh overview of all the events _}.</a>
        </p>
    {% endif %}
</div>