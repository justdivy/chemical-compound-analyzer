package com.college.analyzer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;
import java.util.regex.*;

@WebServlet("/analyze")
public class ChemicalAnalyzerServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String formula = request.getParameter("formula");
formula = formula.trim().toUpperCase();

Map<String,Integer> elements = new HashMap<>();

Pattern pattern = Pattern.compile("([A-Z][a-z]*)(\\d*)");
Matcher matcher = pattern.matcher(formula);

while(matcher.find()){

String element = matcher.group(1);
String countStr = matcher.group(2);

int count = countStr.isEmpty()?1:Integer.parseInt(countStr);

elements.put(element,
elements.getOrDefault(element,0)+count);
}

/* Atomic weights */

Map<String,Double> weights = new HashMap<>();

weights.put("H",1.008);
weights.put("O",16.00);
weights.put("C",12.01);
weights.put("N",14.01);

double molecularWeight = 0;

for(Map.Entry<String,Integer> entry : elements.entrySet()){

double weight = weights.getOrDefault(entry.getKey(),0.0);
molecularWeight += weight * entry.getValue();

}

/* Compound names */

Map<String,String> compoundNames = new HashMap<>();

compoundNames.put("H2O","Water");
compoundNames.put("CO2","Carbon Dioxide");
compoundNames.put("CH4","Methane");
compoundNames.put("NH3","Ammonia");
compoundNames.put("C6H12O6","Glucose");
compoundNames.put("O2","Oxygen Gas");
compoundNames.put("N2","Nitrogen Gas");

String compoundName = compoundNames.get(formula);

if(compoundName == null){
compoundName = "Unknown Compound";
}

request.setAttribute("formula", formula);
request.setAttribute("compoundName", compoundName);
request.setAttribute("elements", elements);
request.setAttribute("weight", molecularWeight);

request.getRequestDispatcher("result.jsp").forward(request,response);

}
}