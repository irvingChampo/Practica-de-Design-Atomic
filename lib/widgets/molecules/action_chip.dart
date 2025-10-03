import 'package:flutter/material.dart';

class CustomActionChip extends StatelessWidget {
  final String text;
  final IconData? icon; // El icono no es obligatorio
  final Color backgroundColor;
  final VoidCallback? onPressed;

  const CustomActionChip({
    Key? key,
    required this.text,
    this.icon,
    this.backgroundColor = Colors.grey,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // aca uso ClipRRect para los bordes redondeados en el InkWell
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: InkWell(
        onTap: onPressed,
        child: Container(
          // ÁTOMO: Contenedor con decoración
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min, // Para que no ocupemos todo el ancho
            children: [
              // Solo mostramos el icono si no es nulo
              if (icon != null) ...[
                // ÁTOMO: Icono
                Icon(icon, color: Colors.white, size: 18),
                const SizedBox(width: 6),
              ],
              // ÁTOMO: Texto
              Text(
                text,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}