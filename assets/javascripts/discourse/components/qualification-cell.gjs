import Component from "@glimmer/component";

export default class QualificationCellComponent extends Component {
  get cellClass() {
    const base = "qualification-cell";
    const extra = this.args.cellClass;

    return extra ? `${base} ${extra}` : base;
  }

  <template>
    <td
      class={{this.cellClass}}
      data-background-color={{@backgroundColor}}
      data-has-qualification={{@hasQualification}}
    >
      <div class="qualification-cell__content">
        {{yield}}
      </div>
    </td>
  </template>
}
