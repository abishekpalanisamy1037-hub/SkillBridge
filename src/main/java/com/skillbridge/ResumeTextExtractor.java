package com.skillbridge;

import java.io.File;
import java.io.IOException;

import org.apache.pdfbox.Loader;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;

public class ResumeTextExtractor {

    public static String extractText(String filePath) {

        try (PDDocument document = Loader.loadPDF(new File(filePath))) {

           PDFTextStripper stripper = new PDFTextStripper();

stripper.setSortByPosition(true);
stripper.setShouldSeparateByBeads(false);

String text = stripper.getText(document);
            System.out.println("PDF Metadata: " + document.getDocumentInformation().getTitle());
System.out.println("PDF Creator: " + document.getDocumentInformation().getCreator());
System.out.println("PDF Page Count: " + document.getNumberOfPages());
System.out.println("Extracted Text Length: " + text.length());
System.out.println("Extracted Text Preview: [" + text + "]");
            return text;

        } catch (IOException e) {

            e.printStackTrace();
            return null;
        }
    }
}
