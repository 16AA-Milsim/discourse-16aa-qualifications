import { Textarea } from "@ember/component";
import DButton from "discourse/ui-kit/d-button";
import { i18n } from "discourse-i18n";

<template>
  {{#if @controller.disallow}}
    <div class="qualifications-empty">
      {{i18n "admin.site_settings.only_admins"}}
    </div>
  {{else}}
  <section class="qualifications-admin">
    <header class="qualifications-admin__header">
      <h1>{{i18n "sixteen_aa_qualifications.admin.title"}}</h1>
      <div class="actions">
        <DButton
          @action={{@controller.saveConfig}}
          @label="sixteen_aa_qualifications.admin.save"
          @icon="check"
          @disabled={{@controller.isSaving}}
          class="btn-primary"
        />
        <DButton
          @action={{@controller.resetToDefaults}}
          @label="sixteen_aa_qualifications.admin.reset"
          @icon="clock-rotate-left"
          @disabled={{@controller.isSaving}}
        />
      </div>
    </header>

    <p class="qualifications-admin__instructions">
      {{i18n "sixteen_aa_qualifications.admin.instructions"}}
    </p>

    <div class="qualifications-admin__section">
      <label for="group-priority">
        {{i18n "sixteen_aa_qualifications.admin.group_priority"}}
      </label>
      <Textarea
        id="group-priority"
        @value={{@controller.groupPriorityText}}
        rows="16"
        class="qualifications-admin__textarea"
      />
    </div>

    <div class="qualifications-admin__section">
      <label for="qualification-definitions">
        {{i18n "sixteen_aa_qualifications.admin.qualification_definitions"}}
      </label>
      <Textarea
        id="qualification-definitions"
        @value={{@controller.qualificationsText}}
        rows="28"
        class="qualifications-admin__textarea"
      />
    </div>

    <aside class="qualifications-admin__hint">
      {{i18n "sixteen_aa_qualifications.admin.seed_warning"}}
    </aside>
  </section>
  {{/if}}
</template>
