package hiliterow

import grails.gorm.transactions.Transactional

class BootStrap {

    def init = { servletContext ->
        populateTestData()
    }

    @Transactional
    void populateTestData() {
        if(Person.count() == 0) {
            (1..10).each {
                new Person(firstName: "First Name #${it}", lastName: "Last Name #${it}").save()
            }
        }
    }
    def destroy = {
    }
}