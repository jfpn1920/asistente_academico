Algoritmo asistente_academico
	Definir opcion, totalRegistros, i, j, idBuscar, siguienteID Como Entero
	Definir encontrado Como Logico
	Dimension id[100]
	Dimension estudiante[100]
	Dimension curso[100]
	Dimension materia[100]
	Dimension docente[100]
	Dimension actividad[100]
	Dimension fecha[100]
	Dimension estado[100]
	Dimension observacion[100]
	totalRegistros <- 0
	siguienteID <- 1
	//----------------------------------------//
	//--|menu_principal_asistente_academico|--//
	//----------------------------------------//
	Repetir
		Escribir "menu principal asistente academico"
		Escribir "1) registrar seguimiento academico"
		Escribir "2) editar seguimiento academico"
		Escribir "3) eliminar seguimiento academico"
		Escribir "4) buscar seguimiento academico"
		Escribir "5) listar seguimientos academicos"
		Escribir "6) ver detalles"
		Escribir "7) mostrar estadisticas"
		Escribir "8) salir"
		Escribir "seleccione una opcion:"
		Leer opcion
		Segun opcion Hacer
			//-------------------------------------//
			//--|registrar_seguimiento_academico|--//
			//-------------------------------------//
			1:
				Escribir "registrar seguimiento academico"
				id[totalRegistros + 1] <- siguienteID
				siguienteID <- siguienteID + 1
				Escribir "ingrese el nombre del estudiante:"
				Leer estudiante[totalRegistros + 1]
				Escribir "ingrese el curso:"
				Leer curso[totalRegistros + 1]
				Escribir "ingrese la materia:"
				Leer materia[totalRegistros + 1]
				Escribir "ingrese el nombre del docente:"
				Leer docente[totalRegistros + 1]
				Escribir "ingrese la actividad academica:"
				Leer actividad[totalRegistros + 1]
				Escribir "ingrese la fecha:"
				Leer fecha[totalRegistros + 1]
				Escribir "ingrese el estado (pendiente/en proceso/entregada/calificada):"
				Leer estado[totalRegistros + 1]
				Escribir "ingrese una observacion:"
				Leer observacion[totalRegistros + 1]
				totalRegistros <- totalRegistros + 1
				Escribir "seguimiento academico registrado correctamente."
			//----------------------------------//
			//--|editar_seguimiento_academico|--//
			//----------------------------------//
			2:
				Escribir "editar seguimiento academico"
				Si totalRegistros = 0 Entonces
					Escribir "no hay seguimientos registrados."
				SiNo
					Escribir "datos registrados a editar"
					Para i <- 1 Hasta totalRegistros Hacer
						Escribir id[i], " | ", estudiante[i], " | ", curso[i], " | ", materia[i], " | ", docente[i], " | ", actividad[i], " | ", fecha[i], " | ", estado[i]
					FinPara
					Escribir "ingrese el id del seguimiento:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalRegistros Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "ingrese el nuevo nombre del estudiante:"
							Leer estudiante[i]
							Escribir "ingrese el nuevo curso:"
							Leer curso[i]
							Escribir "ingrese la nueva materia:"
							Leer materia[i]
							Escribir "ingrese el nuevo docente:"
							Leer docente[i]
							Escribir "ingrese la nueva actividad academica:"
							Leer actividad[i]
							Escribir "ingrese la nueva fecha:"
							Leer fecha[i]
							Escribir "ingrese el nuevo estado:"
							Leer estado[i]
							Escribir "ingrese la nueva observacion:"
							Leer observacion[i]
							Escribir "seguimiento academico editado correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro un seguimiento con ese id."
					FinSi
				FinSi
			//------------------------------------//
			//--|eliminar_seguimiento_academico|--//
			//------------------------------------//
			3:
				Escribir "eliminar seguimiento academico"
				Si totalRegistros = 0 Entonces
					Escribir "no hay seguimientos registrados."
				SiNo
					Escribir "datos registrados a eliminar"
					Para i <- 1 Hasta totalRegistros Hacer
						Escribir id[i], " | ", estudiante[i], " | ", curso[i], " | ", materia[i], " | ", docente[i], " | ", actividad[i], " | ", fecha[i], " | ", estado[i]
					FinPara
					Escribir "ingrese el id del seguimiento:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalRegistros Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Si i < totalRegistros Entonces
								Para j <- i Hasta totalRegistros - 1 Hacer
									id[j] <- id[j + 1]
									estudiante[j] <- estudiante[j + 1]
									curso[j] <- curso[j + 1]
									materia[j] <- materia[j + 1]
									docente[j] <- docente[j + 1]
									actividad[j] <- actividad[j + 1]
									fecha[j] <- fecha[j + 1]
									estado[j] <- estado[j + 1]
									observacion[j] <- observacion[j + 1]
								FinPara
							FinSi
							totalRegistros <- totalRegistros - 1
							Escribir "seguimiento academico eliminado correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro un seguimiento con ese id."
					FinSi
				FinSi
			//----------------------------------//
			//--|buscar_seguimiento_academico|--//
			//----------------------------------//
			4:
				Escribir "buscar seguimiento academico"
				Si totalRegistros = 0 Entonces
					Escribir "no hay seguimientos registrados."
				SiNo
					Escribir "ingrese el id del seguimiento:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalRegistros Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "datos encontrados"
							Escribir id[i], " | ", estudiante[i], " | ", curso[i], " | ", materia[i], " | ", docente[i], " | ", actividad[i], " | ", fecha[i], " | ", estado[i], " | ", observacion[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro un seguimiento con ese id."
					FinSi
				FinSi
			//------------------------------------//
			//--|listar_seguimientos_academicos|--//
			//------------------------------------//
			5:
				Escribir "listar seguimientos academicos"
				Si totalRegistros = 0 Entonces
					Escribir "no hay seguimientos registrados."
				SiNo
					Escribir "datos registrados"
					Para i <- 1 Hasta totalRegistros Hacer
						Escribir id[i], " | ", estudiante[i], " | ", curso[i], " | ", materia[i], " | ", docente[i], " | ", actividad[i], " | ", fecha[i], " | ", estado[i], " | ", observacion[i]
					FinPara
				FinSi				
			//-----------------------------//
			//--|ver_detalles_academicos|--//
			//-----------------------------//
			6:
				Escribir "ver detalles del seguimiento academico"
				Si totalRegistros = 0 Entonces
					Escribir "no hay seguimientos registrados."
				SiNo
					Escribir "ingrese el id del seguimiento:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalRegistros Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "detalles del seguimiento academico"
							Escribir "id: ", id[i]
							Escribir "estudiante: ", estudiante[i]
							Escribir "curso: ", curso[i]
							Escribir "materia: ", materia[i]
							Escribir "docente: ", docente[i]
							Escribir "actividad: ", actividad[i]
							Escribir "fecha: ", fecha[i]
							Escribir "estado: ", estado[i]
							Escribir "observacion: ", observacion[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro un seguimiento con ese id."
					FinSi
				FinSi
			//--------------------------//
			//--|mostrar_estadisticas|--//
			//--------------------------//
			7:
				Escribir "mostrar estadisticas"
				Si totalRegistros = 0 Entonces
					Escribir "no hay seguimientos registrados."
				SiNo
					totalPendientes <- 0
					totalProceso <- 0
					totalEntregadas <- 0
					totalCalificadas <- 0
					Para i <- 1 Hasta totalRegistros Hacer
						Si estado[i] = "pendiente" Entonces
							totalPendientes <- totalPendientes + 1
						FinSi
						Si estado[i] = "en proceso" Entonces
							totalProceso <- totalProceso + 1
						FinSi
						Si estado[i] = "entregada" Entonces
							totalEntregadas <- totalEntregadas + 1
						FinSi
						Si estado[i] = "calificada" Entonces
							totalCalificadas <- totalCalificadas + 1
						FinSi
					FinPara
					Escribir "estadisticas generales"
					Escribir "total de seguimientos: ", totalRegistros
					Escribir "pendientes: ", totalPendientes
					Escribir "en proceso: ", totalProceso
					Escribir "entregadas: ", totalEntregadas
					Escribir "calificadas: ", totalCalificadas
				FinSi
			//------------------------------//
			//--|salir_del_menu_principal|--//
			//------------------------------//
			8:
				Escribir "gracias por utilizar asistente academico."
			De Otro Modo:
				Escribir "opcion no valida."
		FinSegun		
	Hasta Que opcion = 8	
FinAlgoritmo