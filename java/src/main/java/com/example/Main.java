package com.example;

import org.ejml.simple.SimpleMatrix;

public class Main {
    public static void main(String[] args) {
        SimpleMatrix matrixA = new SimpleMatrix(2, 2, true, new double[]{
                1.0, 2.0,
                3.0, 4.0
        });

        // Create another 2x2 matrix
        SimpleMatrix matrixB = new SimpleMatrix(2, 2, true, new double[]{
                5.0, 6.0,
                7.0, 8.0
        });

        // Perform addition: C = A + B
        SimpleMatrix matrixC = matrixA.plus(matrixB);

        // Display the results
        System.out.println("Matrix A:");
        matrixA.print();

        System.out.println("Matrix B:");
        matrixB.print();

        System.out.println("Result (A + B):");
        matrixC.print();
    }
}