import { concat } from "@ember/helper";
import didInsert from "@ember/render-modifiers/modifiers/did-insert";
import didUpdate from "@ember/render-modifiers/modifiers/did-update";
import DTooltip from "discourse/float-kit/components/d-tooltip";
import { or } from "discourse/truth-helpers";
import dIcon from "discourse/ui-kit/helpers/d-icon";
import { i18n } from "discourse-i18n";
import QualificationCell from "../components/qualification-cell";

<template>
  <div class={{concat "qualifications-page " (if
    @controller.isDarkScheme "qualifications-page--dark" "qualifications-page--light" ) }}>
    <div class="qualifications-header">
      <h1>{{i18n "sixteen_aa_qualifications.title"}}</h1>
    </div>

    {{#if @controller.hasRows}}
    <div class="qualifications-table-wrapper" {{didInsert @controller.applyColours}} {{didUpdate @controller.applyColours}}>
      <table class="qualifications-table">
        <thead>
          <tr>
            <th class="user-column">{{i18n "sixteen_aa_qualifications.member_header"}}</th>
            {{#each @controller.qualifications as |qualification|}}
              <th>
                <DTooltip
                  @identifier="qualification-header"
                  @placement="top"
                  @triggerEvent="hover"
                  @hideOn="pointerleave"
                  class="qualification-header-tooltip"
                >
                  <:trigger>
                    <span>
                      {{or qualification.name qualification.badge qualification.key}}
                    </span>
                  </:trigger>
                  <:content>
                    {{qualification.tooltip}}
                  </:content>
                </DTooltip>
              </th>
            {{/each}}
          </tr>
        </thead>
        <tbody>
          {{#each @controller.memberRows as |row|}}
          <tr class="qualification-row">
            <td class="user-cell">
              <div class="user-meta">
                <a
                  class="username"
                  href={{row.user.summaryUrl}}
                  data-username={{row.user.username}}
                >
                  {{row.user.displayName}}
                </a>
                <span class="unit-position">
                  {{#if row.groupLabel}}
                  {{row.groupLabel}}
                  {{else}}
                  {{i18n "sixteen_aa_qualifications.group_heading_unassigned"}}
                  {{/if}}
                </span>
              </div>
            </td>
            {{#each row.user.qualifications as |qual|}}
            <QualificationCell @backgroundColor={{@controller.backgroundColor qual}} @hasQualification={{@controller.hasQualification
              qual}} @cellClass={{if (@controller.hasQualification qual) "qualified" "missing" }}>
              {{#if (@controller.hasQualification qual)}}
              {{#let (@controller.badgeDetails qual) as |badgeDetails|}}
              {{#let (@controller.badgeLink badgeDetails) as |badgeLink|}}
              <DTooltip @identifier="qualification-badge" @placement="bottom" @triggerEvent="hover" @hideOn="pointerleave"
                class="qualification-tooltip">
                <:trigger>
                  <div class="qualification-cell__trigger-wrapper">
                    {{#if badgeLink}}
                    <a class="qualification-cell__trigger" href={{badgeLink}}>
                      {{@controller.displayValueFor qual}}
                    </a>
                    {{else}}
                    <span class="qualification-cell__trigger">
                      {{@controller.displayValueFor qual}}
                    </span>
                    {{/if}}
                  </div>
                </:trigger>
                <:content>
                  {{#if badgeDetails}}
                  <div class="qualification-badge-tooltip">
                    {{#if (or badgeDetails.image_url badgeDetails.icon)}}
                    <div class="qualification-badge-tooltip__icon">
                      {{#if badgeDetails.image_url}}
                      <img alt={{badgeDetails.name}} src={{badgeDetails.image_url}} />
                      {{else if badgeDetails.icon}}
                      {{dIcon badgeDetails.icon}}
                      {{/if}}
                    </div>
                    {{/if}}
                    <div class="qualification-badge-tooltip__body">
                      <div class="qualification-badge-tooltip__name">
                        {{badgeDetails.name}}
                      </div>
                      {{#if (@controller.badgeDescription badgeDetails)}}
                      <div class="qualification-badge-tooltip__description">
                        {{@controller.badgeDescription badgeDetails}}
                      </div>
                      {{/if}}
                    </div>
                  </div>
                  {{/if}}
                </:content>
              </DTooltip>
              {{/let}}
              {{/let}}
              {{else}}
              <div class="qualification-cell__trigger-wrapper qualification-cell__trigger-wrapper--empty">
                <span class="qualification-cell__trigger qualification-cell__trigger--empty">
                  {{@controller.displayValueFor qual}}
                </span>
              </div>
              {{/if}}
            </QualificationCell>
            {{/each}}
          </tr>
          {{/each}}
        </tbody>
      </table>
    </div>
    {{else}}
    <div class="qualifications-empty">
      {{i18n "sixteen_aa_qualifications.empty_state"}}
    </div>
    {{/if}}
  </div>
</template>
