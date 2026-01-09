package com.shrienterprises.controller;

import java.util.UUID;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;

import com.shrienterprises.model.BookTicketModel;

@Controller
public class BookingController {

	@GetMapping("/user/booking")
	public ModelAndView viewBooking() {
		System.out.println("BookingController.viewBooking()");
		ModelAndView mv = new ModelAndView();
		mv.setViewName("booking-page");
		return mv;
	}

	@PostMapping("/user/bookingsubmit")

	// No Need of Model model because if you are not using ModelandView then u can
	// use model otherwise not
	public ModelAndView doBooking(@ModelAttribute BookTicketModel booking , Model model) {

		System.out.println("BookingController.doBooking()");

		String ticketId = "SE-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
		booking.setBookingId(ticketId);
		double pricePerTicket;

		if ("AC".equalsIgnoreCase(booking.getSeatType())) {
			pricePerTicket = 800;
		} else if ("sleeper".equalsIgnoreCase(booking.getSeatType())) {
			pricePerTicket = 700;
		} else {
			pricePerTicket = 400;
		}

		double totalAmount = pricePerTicket * booking.getTicketCount();

		booking.setTotalAmount(totalAmount);

		System.out.println("--- Booking Summary (Shri Enterprise) ---");

		System.out.println("Booking ID        : " + booking.getBookingId());
		System.out.println("Customer Name     : " + booking.getCustomerName());
		System.out.println("Mobile Number     : " + booking.getMobile());
		System.out.println("Source            : " + booking.getSource());
		System.out.println("Destination       : " + booking.getDestination());
		System.out.println("Travel Date       : " + booking.getTravelDate());
		System.out.println("Seat Type         : " + booking.getSeatType());
		System.out.println("Ticket Count      : " + booking.getTicketCount());
		System.out.println("Total Amount      : " + booking.getTotalAmount());

		ModelAndView mv = new ModelAndView("booking-confirmed-page");
//		mv.setViewName("booking-confirmed-page");
		mv.addObject("booking", booking);
		model.addAttribute("booking", ticketId);
		

		return mv;
	}

}
