const script = document.createElement('script');
inSchool = false;
org = "";

script.src = 'https://ipinfo.io?callback=callback';
document.body.appendChild(script);
document.body.removeChild(script);
function callback(data) {
    if (data.org.includes("National Institute of Informatics")) {
        inSchool = true;
        org = data.org;
    }
}
function main() {
    if (inSchool) {
        console.log("Access at " + org);
        var divElement = document.getElementById( "inSchool_hidden" ) ;
        divElement.id = "inSchool" ;
    }
    else {
        console.log("Access at " + org);
        var divElement = document.getElementById( "notSchool_hidden" ) ;
        divElement.id = "notSchool" ;
    }
}