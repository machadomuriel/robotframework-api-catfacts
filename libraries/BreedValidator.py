"""
BreedValidator - Custom Robot Framework Library
Provides keywords to validate breed objects returned by the Cat Facts API.
"""

from robot.api.deco import keyword
from robot.api import logger


class BreedValidator:
    """
    Custom library for validating breed data from the Cat Facts API.

    Provides keyword(s) to assert that each breed object in the response
    contains all required fields with the expected data types.
    """

    ROBOT_LIBRARY_SCOPE = "GLOBAL"
    ROBOT_LIBRARY_VERSION = "1.0.0"

    REQUIRED_FIELDS = ["breed", "country", "origin", "coat", "pattern"]

    @keyword("All Breeds Should Contain Required Fields")
    def all_breeds_should_contain_required_fields(self, breeds_list):
        """
        Verifies that every object in the 'breeds_list' contains all required
        fields and that each field value is of type string.

        Arguments:
        - breeds_list: list of breed dicts returned from the API response's 'data' field.

        Raises AssertionError if any required field is missing or has a non-string value.
        """
        if not isinstance(breeds_list, list):
            raise AssertionError(
                f"Expected 'data' to be a list, but got: {type(breeds_list).__name__}"
            )

        if len(breeds_list) == 0:
            raise AssertionError(
                "The 'data' list is empty — cannot validate breed fields."
            )

        errors = []

        for index, breed in enumerate(breeds_list):
            for field in self.REQUIRED_FIELDS:
                if field not in breed:
                    errors.append(
                        f"Breed at index {index}: missing required field '{field}'. "
                        f"Breed data: {breed}"
                    )
                elif not isinstance(breed[field], str):
                    errors.append(
                        f"Breed at index {index}: field '{field}' expected type str, "
                        f"got {type(breed[field]).__name__}. Value: {breed[field]}"
                    )

        if errors:
            error_summary = "\n".join(errors)
            raise AssertionError(
                f"Breed validation failed with {len(errors)} error(s):\n{error_summary}"
            )

        logger.info(
            f"All {len(breeds_list)} breed object(s) passed required field validation.",
            also_console=True,
        )
