export default {
	name: "QUnit test suite for the UI5 Application: com.demo.myapp",
	defaults: {
		page: "ui5://test-resources/com/demo/myapp/Test.qunit.html?testsuite={suite}&test={name}",
		qunit: {
			version: 2
		},
		sinon: {
			version: 4
		},
		ui5: {
			language: "EN",
			theme: "sap_horizon"
		},
		coverage: {
			only: "com/demo/myapp/",
			never: "test-resources/com/demo/myapp/"
		},
		loader: {
			paths: {
				"com/demo/myapp": "../"
			}
		}
	},
	tests: {
		"unit/unitTests": {
			title: "Unit tests for com.demo.myapp"
		},
		"integration/opaTests": {
			title: "Integration tests for com.demo.myapp"
		}
	}
};
