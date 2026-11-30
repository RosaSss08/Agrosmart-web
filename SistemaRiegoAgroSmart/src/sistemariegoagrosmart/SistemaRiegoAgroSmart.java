/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sistemariegoagrosmart;

/**
 *
 * @author Administrador
 */

import java.util.Scanner;

public class SistemaRiegoAgroSmart {

    static final int SUELO_SECO = 3800;
    static final int SUELO_HUMEDO = 2601;
    static final int AGUA_MINIMA = 1500;

    static final int SECO_1 = 4000;
    static final int MOJADO_1 = 1400;
    static final int SECO_2 = 4000;
    static final int MOJADO_2 = 1400;

    static boolean bomba1Activa = false;
    static boolean bomba2Activa = false;

    public static int calcularHumedad(int lectura, int seco, int mojado) {
        int porcentaje = (lectura - seco) * 100 / (mojado - seco);

        if (porcentaje < 0) {
            porcentaje = 0;
        }

        if (porcentaje > 100) {
            porcentaje = 100;
        }

        return porcentaje;
    }

    public static void main(String[] args) {

        Scanner entrada = new Scanner(System.in);

        int sueloRaw1, sueloRaw2, aguaRaw;
        int humedadSuelo1, humedadSuelo2;

        boolean hayAgua;
        boolean buzzerActivo;
        boolean ventiladorActivo = true;

        String continuar;

        System.out.println("================================");
        System.out.println("   INVERNADERO INTELIGENTE");
        System.out.println("        AGROSMART");
        System.out.println("================================");

        do {

            System.out.println("\n--- LECTURA DE SENSORES ---");

            System.out.print("Ingrese lectura del suelo 1: ");
            sueloRaw1 = entrada.nextInt();

            System.out.print("Ingrese lectura del suelo 2: ");
            sueloRaw2 = entrada.nextInt();

            System.out.print("Ingrese lectura del sensor de agua: ");
            aguaRaw = entrada.nextInt();

            // CALCULAR HUMEDAD

            humedadSuelo1 = calcularHumedad(
                sueloRaw1, SECO_1, MOJADO_1
            );

            humedadSuelo2 = calcularHumedad(
                sueloRaw2, SECO_2, MOJADO_2
            );

            // DETECTAR AGUA

            hayAgua = aguaRaw >= AGUA_MINIMA;

            // CONTROL DE LAS BOMBAS

            if (!hayAgua) {

                bomba1Activa = false;
                bomba2Activa = false;

            } else {

                if (sueloRaw1 >= SUELO_SECO) {
                    bomba1Activa = true;
                }

                if (sueloRaw1 <= SUELO_HUMEDO) {
                    bomba1Activa = false;
                }

                if (sueloRaw2 >= SUELO_SECO) {
                    bomba2Activa = true;
                }

                if (sueloRaw2 <= SUELO_HUMEDO) {
                    bomba2Activa = false;
                }
            }

            // CONTROL DEL BUZZER

            buzzerActivo =
                sueloRaw1 >= SUELO_SECO ||
                sueloRaw2 >= SUELO_SECO;

            // CONTROL DEL VENTILADOR

            ventiladorActivo = true;

            // MOSTRAR INFORMACION DEL SISTEMA

            System.out.println("\n================================");
            System.out.println("       DATOS DEL SISTEMA");
            System.out.println("================================");

            System.out.println("Suelo 1: " + sueloRaw1);
            System.out.println("Humedad 1: " + humedadSuelo1 + "%");

            System.out.println("Suelo 2: " + sueloRaw2);
            System.out.println("Humedad 2: " + humedadSuelo2 + "%");

            System.out.println("Agua: " + aguaRaw);

            System.out.println("Agua detectada: " +
                (hayAgua ? "SI" : "NO"));

            System.out.println("Bomba 1: " +
                (bomba1Activa ? "ENCENDIDA" : "APAGADA"));

            System.out.println("Bomba 2: " +
                (bomba2Activa ? "ENCENDIDA" : "APAGADA"));

            System.out.println("Ventilador: " +
                (ventiladorActivo ? "ENCENDIDO" : "APAGADO"));

            System.out.println("Buzzer: " +
                (buzzerActivo ? "ENCENDIDO" : "APAGADO"));

            System.out.println("================================");

            System.out.print(
                "¿Desea realizar otra lectura? (S/N): "
            );

            continuar = entrada.next();

        } while (continuar.equalsIgnoreCase("S"));

        System.out.println("\nSistema AgroSmart finalizado.");

        entrada.close();
    }
}
