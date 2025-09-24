package com.maximiliano.controladores;

import java.util.HashMap;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestBody;



@Controller
public class ControladorLibros {
    private static HashMap<String, String> listaLibros = new HashMap<String, String>();

    public ControladorLibros() {
	listaLibros.put("Odisea", "Homero");	
	listaLibros.put("Don Quijote de la Mancha", "Miguel de Cervantes");
	listaLibros.put("El Código Da Vinci", "Dan Brown");		
	listaLibros.put("Alicia en el país de las maravillas", "Lewis Carroll");
	listaLibros.put("El Hobbit", "J.R.R. Tolkien");	
	listaLibros.put("El alquimista", "Paulo Coelho");	
}

@GetMapping("/libros")
public String obtenerTodosLosLibros(Model model) {
    model.addAttribute("libros", listaLibros);
    return "libros";
}

@GetMapping("/libros/{nombre}")
public String obtenerInformacionDelLibro(@PathVariable String nombre, Model model) {
    String autor = listaLibros.get(nombre);

    if (autor == null) {
        model.addAttribute("error", "El libro no se encuentra en nuestra lista");
        return "detalleLibro";
    }

    model.addAttribute("nombre", nombre);
    model.addAttribute("autor", autor);
    return "detalleLibro";
}


@GetMapping("/libros/formulario")
public String formularioLibro() {
    return "formularioLibros";
}

//@PostMapping("/procesa/libro")
//public String guardarLibro(@RequestParam String nombreLibro, @RequestParam String nombreAutor, Model model) {
    //listaLibros.put(nombreLibro, nombreAutor);
    //model.addAttribute("mensaje", "Libro agregado correctamente");
    //return "redirect:/libros"; 
//}

@PostMapping("/procesa/libro")
public String guardarLibro(@RequestParam ("nombreLibro") String  nombre,
                           @RequestParam ("nombreAutor") String autor){
    listaLibros.put(nombre, autor);
    return "redirect:/libros";
}

}
