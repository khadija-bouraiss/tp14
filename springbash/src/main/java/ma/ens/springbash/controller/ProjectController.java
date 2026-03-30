package ma.ens.springbash.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import java.util.Map;
import java.util.HashMap;

@RestController
@RequestMapping("/api")
public class ProjectController {

  @GetMapping("/project-info")
  public Map<String, String> getProjectInfo() {
    Map<String, String> info = new HashMap<>();
    // Utilisez bien .put(cle, valeur)
    info.put("projectName", "SpringBash DevOps");
    info.put("author", "Etudiante SIR - FSTG");
    info.put("module", "Administration Système & DevOps");
    info.put("status", "Validated");
    return info;
  }
}