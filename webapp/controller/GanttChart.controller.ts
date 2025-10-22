import BaseController from "./BaseController";
import MessageBox from "sap/m/MessageBox";
import VBox from "sap/m/VBox";
import HBox from "sap/m/HBox";
import Text from "sap/m/Text";
import Input from "sap/m/Input";
import DatePicker from "sap/m/DatePicker";
import Select from "sap/m/Select";
import Dialog from "sap/m/Dialog";
import Button from "sap/m/Button";
import Label from "sap/m/Label";
import Item from "sap/ui/core/Item";
import ResourceBundle from "sap/base/i18n/ResourceBundle";
import ResourceModel from "sap/ui/model/resource/ResourceModel";

interface Task {
	id: string;
	name: string;
	assignedTo: string;
	startDate: Date;
	endDate: Date;
	status: "pending" | "inProgress" | "completed";
	progress: number;
}

/**
 * @namespace com.demo.myapp.controller
 */
export default class GanttChart extends BaseController {
	private tasks: Task[] = [];
	private timelineStartDate: Date = new Date();
	private timelineEndDate: Date = new Date();
	private pixelsPerDay = 30;
	private resourceBundle: ResourceBundle;

	public onInit(): void {
		// Get resource bundle synchronously
		const oModel = this.getOwnerComponent().getModel("i18n") as ResourceModel;
		this.resourceBundle = (oModel.getResourceBundle() as unknown) as ResourceBundle;

		// Initialize with sample data
		this.initializeSampleData();
		this.calculateTimelineBounds();
		this.renderTimeline();
		this.renderGanttRows();
	}

	private getText(key: string): string {
		return this.resourceBundle.getText(key) || key;
	}

	private initializeSampleData(): void {
		const today = new Date();

		this.tasks = [
			{
				id: "1",
				name: "Diseño de la aplicación",
				assignedTo: "María García",
				startDate: new Date(today.getFullYear(), today.getMonth(), 1),
				endDate: new Date(today.getFullYear(), today.getMonth(), 10),
				status: "completed",
				progress: 100
			},
			{
				id: "2",
				name: "Desarrollo del backend",
				assignedTo: "Juan Pérez",
				startDate: new Date(today.getFullYear(), today.getMonth(), 5),
				endDate: new Date(today.getFullYear(), today.getMonth(), 25),
				status: "inProgress",
				progress: 60
			},
			{
				id: "3",
				name: "Desarrollo del frontend",
				assignedTo: "Ana Martínez",
				startDate: new Date(today.getFullYear(), today.getMonth(), 12),
				endDate: new Date(today.getFullYear(), today.getMonth() + 1, 5),
				status: "inProgress",
				progress: 40
			},
			{
				id: "4",
				name: "Testing y QA",
				assignedTo: "Carlos López",
				startDate: new Date(today.getFullYear(), today.getMonth(), 20),
				endDate: new Date(today.getFullYear(), today.getMonth() + 1, 10),
				status: "pending",
				progress: 0
			},
			{
				id: "5",
				name: "Documentación",
				assignedTo: "Laura Rodríguez",
				startDate: new Date(today.getFullYear(), today.getMonth(), 15),
				endDate: new Date(today.getFullYear(), today.getMonth() + 1, 15),
				status: "inProgress",
				progress: 30
			},
			{
				id: "6",
				name: "Despliegue a producción",
				assignedTo: "Pedro Sánchez",
				startDate: new Date(today.getFullYear(), today.getMonth() + 1, 10),
				endDate: new Date(today.getFullYear(), today.getMonth() + 1, 15),
				status: "pending",
				progress: 0
			}
		];
	}

	private calculateTimelineBounds(): void {
		if (this.tasks.length === 0) {
			this.timelineStartDate = new Date();
			this.timelineEndDate = new Date();
			this.timelineEndDate.setMonth(this.timelineEndDate.getMonth() + 3);
			return;
		}

		// Find min and max dates
		let minDate = this.tasks[0].startDate;
		let maxDate = this.tasks[0].endDate;

		this.tasks.forEach(task => {
			if (task.startDate < minDate) minDate = task.startDate;
			if (task.endDate > maxDate) maxDate = task.endDate;
		});

		// Add some padding
		this.timelineStartDate = new Date(minDate);
		this.timelineStartDate.setDate(1); // Start of month

		this.timelineEndDate = new Date(maxDate);
		this.timelineEndDate.setMonth(this.timelineEndDate.getMonth() + 1);
		this.timelineEndDate.setDate(0); // End of month
	}

	private renderTimeline(): void {
		const timelineHeader = this.byId("timelineHeader") as HBox;
		if (!timelineHeader) return;

		timelineHeader.destroyItems();

		const currentDate = new Date(this.timelineStartDate);
		const monthNames = ["Ene", "Feb", "Mar", "Abr", "May", "Jun", "Jul", "Ago", "Sep", "Oct", "Nov", "Dic"];

		while (currentDate <= this.timelineEndDate) {
			const year = currentDate.getFullYear();
			const month = currentDate.getMonth();
			const daysInMonth = new Date(year, month + 1, 0).getDate();
			const monthWidth = daysInMonth * this.pixelsPerDay;

			const monthBox = new VBox({
				width: `${monthWidth}px`,
				items: [
					new Text({
						text: `${monthNames[month]} ${year}`,
						textAlign: "Center"
					}).addStyleClass("ganttMonthLabel")
				]
			}).addStyleClass("ganttMonthBox");

			timelineHeader.addItem(monthBox);

			currentDate.setMonth(currentDate.getMonth() + 1);
		}
	}

	private renderGanttRows(): void {
		const ganttRows = this.byId("ganttRows") as VBox;
		if (!ganttRows) return;

		ganttRows.destroyItems();

		this.tasks.forEach(task => {
			const row = this.createGanttRow(task);
			ganttRows.addItem(row);
		});
	}

	private createGanttRow(task: Task): HBox {
		const statusColors: Record<string, string> = {
			pending: "#e76500",
			inProgress: "#0070f2",
			completed: "#30914c"
		};

		// Calculate position and width
		const daysSinceStart = Math.floor((task.startDate.getTime() - this.timelineStartDate.getTime()) / (1000 * 60 * 60 * 24));
		const duration = Math.floor((task.endDate.getTime() - task.startDate.getTime()) / (1000 * 60 * 60 * 24)) + 1;

		const leftPosition = daysSinceStart * this.pixelsPerDay;
		const barWidth = duration * this.pixelsPerDay;

		const row = new HBox({
			alignItems: "Center",
			items: [
				new VBox({
					width: "250px",
					justifyContent: "Center",
					items: [
						new Text({ text: task.name }).addStyleClass("ganttTaskName")
					]
				}).addStyleClass("ganttTaskCell"),
				new VBox({
					width: "150px",
					justifyContent: "Center",
					items: [
						new Text({ text: task.assignedTo }).addStyleClass("ganttAssignedTo")
					]
				}).addStyleClass("ganttTaskCell"),
				new HBox({
					width: "100%",
					items: [
						new HBox({
							items: [
								new VBox({
									width: `${barWidth}px`,
									items: [
										new Text({
											text: `${task.progress}%`,
											textAlign: "Center"
										}).addStyleClass("ganttBarText")
									]
								}).addStyleClass("ganttBar").addStyleClass(`ganttBar-${task.status}`)
							]
						}).addStyleClass("ganttBarContainer").addStyleClass("sapUiTinyMarginBegin")
							.setProperty("style", `margin-left: ${leftPosition}px; background-color: ${statusColors[task.status]};`)
					]
				}).addStyleClass("ganttTimelineCell")
			]
		}).addStyleClass("ganttRow");

		return row;
	}

	private getDaysBetween(date1: Date, date2: Date): number {
		const oneDay = 1000 * 60 * 60 * 24;
		const diffTime = Math.abs(date2.getTime() - date1.getTime());
		return Math.ceil(diffTime / oneDay);
	}

	public onAddTask(): void {
		const dialog = new Dialog({
			title: this.getText("addTaskDialogTitle"),
			contentWidth: "500px",
			content: [
				new VBox({
					items: [
						new Label({ text: this.getText("taskNameLabel"), required: true }),
						new Input({ id: "taskNameInput", placeholder: this.getText("taskNamePlaceholder") }),
						new Label({ text: this.getText("assignedToLabel"), required: true }).addStyleClass("sapUiTinyMarginTop"),
						new Input({ id: "assignedToInput", placeholder: this.getText("assignedToPlaceholder") }),
						new Label({ text: this.getText("startDateLabel"), required: true }).addStyleClass("sapUiTinyMarginTop"),
						new DatePicker({ id: "startDatePicker", placeholder: "dd/mm/yyyy" }),
						new Label({ text: this.getText("endDateLabel"), required: true }).addStyleClass("sapUiTinyMarginTop"),
						new DatePicker({ id: "endDatePicker", placeholder: "dd/mm/yyyy" }),
						new Label({ text: this.getText("statusLabel"), required: true }).addStyleClass("sapUiTinyMarginTop"),
						new Select({
							id: "statusSelect",
							items: [
								new Item({ key: "pending", text: this.getText("pending") }),
								new Item({ key: "inProgress", text: this.getText("inProgress") }),
								new Item({ key: "completed", text: this.getText("completed") })
							],
							selectedKey: "pending"
						})
					]
				}).addStyleClass("sapUiSmallMargin")
			],
			beginButton: new Button({
				text: this.getText("addBtn"),
				type: "Emphasized",
				press: () => {
					this.saveNewTask(dialog);
				}
			}),
			endButton: new Button({
				text: this.getText("cancelBtn"),
				press: () => {
					dialog.close();
				}
			}),
			afterClose: () => {
				dialog.destroy();
			}
		});

		this.getView()?.addDependent(dialog);
		dialog.open();
	}

	private saveNewTask(dialog: Dialog): void {
		const vbox = dialog.getContent()[0] as VBox;
		const taskNameInput = vbox.getItems()[1] as Input;
		const assignedToInput = vbox.getItems()[3] as Input;
		const startDatePicker = vbox.getItems()[5] as DatePicker;
		const endDatePicker = vbox.getItems()[7] as DatePicker;
		const statusSelect = vbox.getItems()[9] as Select;

		const taskName = taskNameInput.getValue();
		const assignedTo = assignedToInput.getValue();
		const startDate = startDatePicker.getDateValue();
		const endDate = endDatePicker.getDateValue();
		const status = statusSelect.getSelectedKey() as "pending" | "inProgress" | "completed";

		if (!taskName || !assignedTo || !startDate || !endDate) {
			MessageBox.error(this.getText("fillAllFieldsMsg"));
			return;
		}

		if (startDate > endDate) {
			MessageBox.error(this.getText("invalidDatesMsg"));
			return;
		}

		const newTask: Task = {
			id: (this.tasks.length + 1).toString(),
			name: taskName,
			assignedTo: assignedTo,
			startDate: startDate,
			endDate: endDate,
			status: status,
			progress: status === "completed" ? 100 : status === "inProgress" ? 50 : 0
		};

		this.tasks.push(newTask);
		this.calculateTimelineBounds();
		this.renderTimeline();
		this.renderGanttRows();

		dialog.close();
		MessageBox.success(this.getText("taskAddedMsg"));
	}

	public onNavBack(): void {
		this.navTo("main");
	}
}
