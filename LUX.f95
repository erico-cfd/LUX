! GOOD MORNING WORLD :D

PROGRAM LUX

    IMPLICIT NONE

    !================================
    !   1.0- DECLARING VARIABLES
    !================================

    INTEGER :: N
    REAL(8), ALLOCATABLE :: A(:,:)
    REAL(8), ALLOCATABLE :: B(:) 
    REAL(8), ALLOCATABLE :: X(:)
    REAL(8), ALLOCATABLE :: L(:,:)
    REAL(8), ALLOCATABLE :: U(:,:) 
    REAL(8), ALLOCATABLE :: Y(:)
    INTEGER :: I,J,K 
    REAL(8) :: S
    REAL(8) :: AUX

    !==================================
    !   2.0 - WORK DECOMPOSITION OUT
    !==================================

    READ(*,*) N

    ALLOCATE(A(N,N), L(N,N), U(N,N), B(N), X(N), Y(N))

    DO I = 1, N

        READ(*,*) (A(I,J), J = 1, N)

    END DO

    DO I = 1, N

        READ(*,*) B(I)

    END DO


    L = 0.0D0
    U = 0.0D0

    DO K = 1, N

        L(K,K) = 1.0D0

        DO J = K, N
            
            S = 0.0D0
        
            DO I = 1, K-1
            
                S = S + L(K,I) * U(I,J) 


            END DO
            
            U(K,J) = A(K,J) - S

        END DO

        DO I = K + 1, N

            S = 0.0D0

            DO J = 1, K-1 

                S = S + L(I,J) * U(J,K)

            END DO

         L(I,K) = (A(I,K) - S) / U(K,K)

        END DO

    END DO

    DO I = 1, N

        AUX = 0.0D0
        DO J = 1, I-1
            AUX = AUX + L(I,J) * Y(J)
        END DO
        Y(I) = B(I) - AUX
    END DO

    DO I = N, 1, -1

        AUX = 0.0D0

        DO J = I+1, N

            AUX = AUX + U(I,J) * X(J)

        END DO

        X(I) = (Y(I) - AUX) / U(I,I)
        
    END DO

    !================================
    ! 3.0 - DELIVER RESULTS
    !================================

    DO I = 1, N

        WRITE(*,*) 'X(', I, ') =', X(I)

    END DO

    DEALLOCATE(A, L, U, B, X,  Y)


    ! DONE ;-)



END PROGRAM LUX