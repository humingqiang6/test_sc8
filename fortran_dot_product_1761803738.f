C     Fortran subroutine to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
C
C     Calculate the dot product of two vectors A and B
C
C     Parameters:
C     A - First vector (input)
C     B - Second vector (input)
C     N - Size of vectors (input)
C     RESULT - Dot product result (output)
C
      INTEGER N
      REAL A(N), B(N)
      REAL RESULT
      INTEGER I
C
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
C
      RETURN
      END
C
C     Example program to test the subroutine
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 5)
      REAL VEC1(N), VEC2(N), DOT_RESULT
      INTEGER I
C
C     Initialize test vectors
      DO I = 1, N
        VEC1(I) = REAL(I)
        VEC2(I) = REAL(I * 2)
      END DO
C
C     Call the subroutine
      CALL DOT_PRODUCT_VEC(VEC1, VEC2, N, DOT_RESULT)
C
C     Print the result
      PRINT *, 'Dot product result: ', DOT_RESULT
C
      STOP
      END