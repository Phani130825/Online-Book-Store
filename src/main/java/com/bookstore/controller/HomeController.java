package com.bookstore.controller;

import com.bookstore.model.Book;
import com.bookstore.service.BookService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
@RequiredArgsConstructor
public class HomeController {

    private final BookService bookService;

    @GetMapping("/")
    public String home(Model model) {
        List<Book> books = bookService.getAvailableBooks();
        List<String> categories = bookService.getAllCategories();

        model.addAttribute("books", books);
        model.addAttribute("categories", categories);

        return "index";
    }

    @GetMapping("/search")
    public String search(@RequestParam(required = false) String keyword,
            @RequestParam(required = false) String category,
            Model model) {
        List<Book> books;

        if (keyword != null && !keyword.isEmpty()) {
            books = bookService.searchBooks(keyword);
        } else if (category != null && !category.isEmpty()) {
            books = bookService.getBooksByCategory(category);
        } else {
            books = bookService.getAvailableBooks();
        }

        List<String> categories = bookService.getAllCategories();

        model.addAttribute("books", books);
        model.addAttribute("categories", categories);
        model.addAttribute("keyword", keyword);
        model.addAttribute("selectedCategory", category);

        return "search-simple";
    }

    @GetMapping("/about")
    public String about() {
        return "about";
    }

    @GetMapping("/contact")
    public String contact() {
        return "contact";
    }
}
