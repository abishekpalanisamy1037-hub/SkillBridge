package com.skillbridge;

import java.io.File;
import java.io.IOException;

import org.apache.pdfbox.Loader;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.rendering.PDFRenderer;
import org.apache.pdfbox.rendering.ImageType;

import net.sourceforge.tess4j.Tesseract;
import net.sourceforge.tess4j.TesseractException;

import java.awt.image.BufferedImage;

public class ResumeOCR {

    public static String extractText(String pdfPath) {

        StringBuilder extractedText = new StringBuilder();

        Tesseract tesseract = new Tesseract();

        tesseract.setDatapath(
            "C:\\Program Files\\Tesseract-OCR\\tessdata"
        );

        tesseract.setLanguage("eng");

        try (PDDocument document =
                Loader.loadPDF(new File(pdfPath))) {

            PDFRenderer renderer = new PDFRenderer(document);

            for (int i = 0; i < document.getNumberOfPages(); i++) {

                BufferedImage image =
                    renderer.renderImageWithDPI(i, 300, ImageType.RGB);

                String pageText = tesseract.doOCR(image);

                extractedText.append(pageText).append("\n");
            }

        } catch (IOException | TesseractException e) {

            e.printStackTrace();
            return null;
        }

        return extractedText.toString();
    }
}