const cds = require('@sap/cds');
// const jwtDecode = require('jwt-decode');
const fetch = require('node-fetch');
const axios = require('axios')
// var nodemailer = require("nodemailer");
let base64 = require('base-64');

const xml2js = require('xml2js');
// let username = 'PIPORTALUSER';
// let username = process.env.WS_ERP_USERNAME;
// let password = process.env.WS_ERP_PASSWORD;
// let erp_ip = process.env.WS_ERP_IP;
// let osinergmin_ip = process.env.WS_OSINERGMIN_IP;
// // let username = "PIPORTALUSER";
// // let password = 'P3tr0p3ru';

// // let username = process.env.WS_ERP_USERNAME;
// // let password = process.env.WS_ERP_PASSWORD;
let usernameIas = process.env.WS_IAS_USERNAME;
let passwordIas = process.env.WS_IAS_PASSWORD;

// let smtp_host = process.env.SMTP_HOST;
// let smtp_port = process.env.SMTP_PORT;

module.exports = cds.service.impl(srv => {

    srv.on('READ', 'obtUser', _obtenerUsuario)
    
    async function _obtenerUsuario(req) {
        var vID = 1;

        var myRes = req.user;
        var nameId = req.user.id;
        var nombreCompleto = "";
        // var usernameIas = "bb289973-69ea-419a-b03c-eadd10f7974f";
        // var passwordIas = "auNZ?M6Fg9460pXMFf7OK.orN8FiNMUW:GY";
        //var usernameIas = "cbf122ab-f0c3-4dd1-aa02-fd3b1dac9315";
        //var passwordIas = "NSvu743?o6O?.iWob_YnLVhQ?Qvt]ZQfZ3";        
        var xml_id = "";
        var respuesta = "";
        var myResponse = "";

        const url = 'https://akkoeannk.accounts.ondemand.com/service/users?name_id=' + nameId;
        let myHeaders = new fetch.Headers();
        let myBody;
        // let myBody = '<soap:Envelope xmlns:soap="http://www.w3.org/2003/05/soap-envelope" xmlns:ser="http://services.webservices.scop.osinergmin.com">' +
        try {

            myHeaders.append('Content-Type', 'application/soap+xml;charset=UTF-8');
            myHeaders.append('Authorization', 'Basic ' + base64.encode(usernameIas + ":" + passwordIas));
            // console.log(myBody);
            respuesta = await fetch(url, { method: 'GET', body: myBody, headers: myHeaders });
            // console.log(respuesta);
            myResponse = await respuesta.text();
            // console.log(myResponse);
        } catch (ews) {
            console.log(ews);
        }
        xml_id = myResponse;
        if (xml_id != "") {
            try {

                const xml2js = require('xml2js');

                xml2js.parseString(xml_id, { mergeAttrs: true }, (err, result) => {
                    if (err) {
                        throw err;
                    }

                    // `result` is a JavaScript object
                    // convert it to a JSON string
                    const json = JSON.stringify(result, null, 4);
                    console.log(json);
                    // var nombreComp = json.first_name + " " + json.last_name;
                    // console.log(nombreComp);
                    // save JSON in a file
                    // fs.writeFileSync('user.json', json);

                    // var string = JSON.stringify(json);
                    var resultado = json;

                    var resultObj = JSON.parse(resultado);
                    var user = resultObj['user'];
                    var Login_nameObj = JSON.stringify(user['login_name']);
                    Login_nameObj = Login_nameObj.replace("[", "");
                    Login_nameObj = Login_nameObj.replace('"', "");
                    Login_nameObj = Login_nameObj.replace('"', "");
                    Login_nameObj = Login_nameObj.replace("]", "");  

                    var nombreObj = JSON.stringify(user['first_name']);
                    nombreObj = nombreObj.replace("[", "");
                    nombreObj = nombreObj.replace('"', "");
                    nombreObj = nombreObj.replace('"', "");
                    nombreObj = nombreObj.replace("]", "");

                    var apellidoObj = JSON.stringify(user['last_name']);
                    apellidoObj = apellidoObj.replace("[", "");
                    apellidoObj = apellidoObj.replace('"', "");
                    apellidoObj = apellidoObj.replace('"', "");
                    apellidoObj = apellidoObj.replace("]", "");

                    nombreCompleto =Login_nameObj;// nombreObj + " " + apellidoObj;

                    // var result = result.replace(/(^\[)/, '');
                    // result = result.replace(/(\]$)/, '');
                    // console.log(result);

                    // try {
                    //     var resultObj = JSON.parse(result);
                    //     console.log(resultObj);
                    // } catch (e) {
                    //     console.log("Error, not a valid JSON string");
                    // }
                });
            } catch (e) {
                console.log(e);
            }
        }
        return req.reply({ ID: vID, Resp: myRes, myResponse, nombreCompleto});
        //return req.reply({ ID: vID, Resp: myRes });
    }             
})