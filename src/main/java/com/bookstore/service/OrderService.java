package com.bookstore.service;

import com.bookstore.model.Book;
import com.bookstore.model.Order;
import com.bookstore.model.OrderItem;
import com.bookstore.model.User;
import com.bookstore.repository.OrderRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional
public class OrderService {

    private final OrderRepository orderRepository;
    private final BookService bookService;
    private final UserService userService;

    public List<Order> getAllOrders() {
        return orderRepository.findAllOrdersDesc();
    }

    public Optional<Order> getOrderById(Long id) {
        return orderRepository.findById(id);
    }

    public List<Order> getOrdersByUser(Long userId) {
        return orderRepository.findByUserIdOrderByCreatedAtDesc(userId);
    }

    public List<Order> getOrdersByStatus(Order.OrderStatus status) {
        return orderRepository.findByStatus(status);
    }

    public Order createOrder(Long userId, List<OrderItem> items, String shippingAddress, String paymentMethod) {
        User user = userService.getUserById(userId)
                .orElseThrow(() -> new RuntimeException("User not found with id: " + userId));

        Order order = new Order();
        order.setUser(user);
        order.setShippingAddress(shippingAddress);
        order.setPaymentMethod(paymentMethod);
        order.setStatus(Order.OrderStatus.PENDING);

        for (OrderItem item : items) {
            Book book = bookService.getBookById(item.getBook().getId())
                    .orElseThrow(() -> new RuntimeException("Book not found with id: " + item.getBook().getId()));

            if (!bookService.isBookAvailable(book.getId(), item.getQuantity())) {
                throw new RuntimeException("Insufficient stock for book: " + book.getTitle());
            }

            item.setBook(book);
            item.setPrice(book.getPrice());
            order.addOrderItem(item);

            // Reduce stock
            bookService.updateStock(book.getId(), -item.getQuantity());
        }

        return orderRepository.save(order);
    }

    public Order updateOrderStatus(Long orderId, Order.OrderStatus status) {
        Order order = orderRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found with id: " + orderId));

        order.setStatus(status);
        return orderRepository.save(order);
    }

    public void cancelOrder(Long orderId) {
        Order order = orderRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found with id: " + orderId));

        if (order.getStatus() == Order.OrderStatus.SHIPPED ||
                order.getStatus() == Order.OrderStatus.DELIVERED) {
            throw new RuntimeException("Cannot cancel order that is already shipped or delivered");
        }

        // Restore stock for all items
        for (OrderItem item : order.getOrderItems()) {
            bookService.updateStock(item.getBook().getId(), item.getQuantity());
        }

        order.setStatus(Order.OrderStatus.CANCELLED);
        orderRepository.save(order);
    }

    public void deleteOrder(Long id) {
        Order order = orderRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Order not found with id: " + id));

        // Restore stock if order is not delivered
        if (order.getStatus() != Order.OrderStatus.DELIVERED &&
                order.getStatus() != Order.OrderStatus.CANCELLED) {
            for (OrderItem item : order.getOrderItems()) {
                bookService.updateStock(item.getBook().getId(), item.getQuantity());
            }
        }

        orderRepository.delete(order);
    }

    public List<Order> getOrdersByDateRange(LocalDateTime startDate, LocalDateTime endDate) {
        return orderRepository.findByCreatedAtBetween(startDate, endDate);
    }

    public Long countUserOrders(Long userId) {
        return orderRepository.countOrdersByUserId(userId);
    }
}
