package util;

import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

import java.util.Properties;

public class MailUtilGmail {
    public static void sendMail(String to, String from, String subject, String body, boolean isBodyHtml) throws MessagingException {
//                Get email session
        Properties props= new Properties();
        props.put("mail.transport.protocol", "smtps");
        props.put("mail.smtps.host", "smtp.gmail.com");
        props.put("mail.smtps.port", "465");
        props.put("mail.smtps.auth", "true");
        props.put("mail.smtps.quitwait", "false");
        Session session = Session.getDefaultInstance(props);
        session.setDebug(true);
//        Create message
        Message message = new MimeMessage(session);
        message.setSubject(subject);
        if (isBodyHtml) {
            message.setContent(body, "text/html; charset=utf-8");
        } else {
            message.setText(body);
        }
//        Address the message
        Address fromAddress = new InternetAddress(from);
        Address toAddress = new InternetAddress(to);
        message.setFrom(fromAddress);
        message.setRecipient(Message.RecipientType.TO, toAddress);
//        Send message
        Transport transport = session.getTransport();
        transport.connect(
                System.getenv("SMTP_USER"),
                System.getenv("SMTP_APP_PASSWORD")
        );
        transport.sendMessage(message, message.getAllRecipients());
        transport.close();
    }
}
