/*CSPDxTH.R ~ Ripamonti Angelo*/
/*Descrizione:*/
/*Si dirige al primo angolo disponibile,*/ 
/*successivamente scanna a 90° e se trova nemici spara.*/
/*Una volta subiti 50% danni inizia a girare in tondo sparando a vista*/

/*Main Program*/
int mapAngle; /*Dichiarazione Variabile Globale*/
main(){
    int x,y; /*Dichiarazione variabili di posizione*/
    x=loc_x(); /*Assegno a x la posizione delle x ove spawna il robot*/
    y=loc_y(); /*Assegno a y la posizione delle y ove spawna il robot*/
    /*Go to an angle*/
    if(y>500){ 
        if(x>500){
            mapAngle=3; 
            go(990,990); /*Va all'angolo'*/
            while(damage()<50){ /*Fintantochè non riceve 50% di danni*/
                shoot(); /*Spara a 90°*/
            }
            while(1){ /*Ciclo infinito per girare in tondo all'arena e sparare'*/
                while(loc_x()>10){
                    drive(180,100);
                    fire();
                }
                while(loc_y()>10){
                    drive(270,100);
                    fire();
                }
                while(loc_x()<990){
                    drive(0,100);
                    fire();
                }
                while(loc_y()<990){
                    drive(90,100);
                    fire();
                }
            }
        }
        else{ /*Replica antecedente ma con angolo differente*/
            mapAngle=2;
            go(10,990);
            while(damage()<50){
                shoot();
            }
            while(1){
                while(loc_y()>10){
                    drive(270,100);
                    fire();
                }
                while(loc_x()<990){
                    drive(0,100);
                    fire();
                }
                while(loc_y()<990){
                    drive(90,100);
                    fire();
                }
                while(loc_x()>10){
                    drive(180,100);
                    fire();
                }
            }
        }
    }
    else{
        if(x>500){ /*Replica antecedente ma con angolo differente*/
            mapAngle=4;
            go(990,10);
            while(damage()<50){
                shoot();
            }
            while(1){
                while(loc_y()<990){
                    drive(90,100);
                    fire();
                }
                while(loc_x()>10){
                    drive(180,100);
                    fire();
                }
                while(loc_y()>10){
                    drive(270,100);
                    fire();
                }
                while(loc_x()<990){
                    drive(0,100);
                    fire();
                }
            }
        }
        else{ /*Replica antecedente ma con angolo differente*/
            mapAngle=1;
            go(10,10);
            while(damage()<50){
                shoot();
            }
            while(1){
                while(loc_x()<990){
                    drive(0,100);
                    fire();   
                }
                while(loc_y()<990){
                    drive(90,100);
                    fire();
                }
                while(loc_x()>10){
                    drive(180,100);
                    fire();
                }
                while(loc_y()>10){
                    drive(270,100);
                    fire();            
                }
            }
        }
    }
}

/*Function of Attack*/
int ang,dist;
fire(){ /*Principally routine of attack*/
    while (speed() > 0){ /*Se è in movimento*/
        if(dist=scan(ang,10)){ /*Scanerizza*/
            cannon(ang,dist); /*Spara se ha trovato qualcuno*/
        }
        else{
            ang+=21; /*Incrementa l'angolo se non trova nessuno'*/
        }
    }
}
shoot(){ /*Secondary routine of atttack*/
    int check= -1;
    if(mapAngle==1){ /* da 0° a 90° */
        ang=0;
        while(damage()<50){ /*Fintantochè non prende 50% di danno*/
            if(dist=scan(ang,10)){ /*Scannerizza*/
                cannon(ang,dist); /*Spara*/
            }
            else{
                if(ang >= 90 || check==1){ /*Se supera i 90° torna indietro sino ai 0°*/
                    check=1;
                    ang-=5; /*Decrementa l'angolo'*/
                    if(ang<=0){
                        check = -1;
                    }
                }
                else{
                    ang+=5; /*Increementa l'angolo'*/
                }
            }
        }
    }
    else if(mapAngle==2){ /* Da 180° a 90° */
        ang=180;
        while(damage()<50){ /*Replica antecedente ma con angolo differente*/
            if(dist=scan(ang,10)){
                cannon(ang,dist);
            }
            else{
                if(ang <= 90 || check==1){ /*Se va sotto i 90° torna indietro fino ai 180°*/
                    check=1;
                    ang+=5; /*Incrementa l'angolo'*/
                    if(ang>=180){
                        check = -1;
                    }
                }
                else{
                    ang-=5; /*Decrementa l'angolo'*/
                }
            }
        }
    }
    else if(mapAngle==3){ /* Da 270° a 180° */
        ang=270;
        while(damage()<50){ /*Replica antecedente ma con angolo differente*/
            if(dist=scan(ang,10)){
                cannon(ang,dist);
            }
            else{
                if(ang <= 180 || check==1){ /*Se va sotto i 180° torna indietro fino ai 270°*/
                    check=1;
                    ang+=5; /*Incrementa l'angolo'*/
                    if(ang>=270){
                        check = -1;
                    }
                }
                else{
                    ang-=5; /*Decrementa l'angolo'*/
                }
            }
        }
    }
    else if(mapAngle==4){ /* Da 0° a 270° */
        ang=0;
        while(damage()<50){ /*Replica antecedente ma con angolo differente*/
            if(dist=scan(ang,10)){
                cannon(ang,dist);
            }
            else{
                if(ang >= 270 || check==1){ /*Se supera i 270° torna indietro sino ai 0°*/
                    check=1;
                    ang-=5; /*Decrementa l'angolo'*/
                    if(ang<=0){
                        check = -1;
                    }
                }
                else{
                    ang+=5; /*Increementa l'angolo'*/
                }
            }
        }
    }
}

/*Function of Movement - Rabbit*/
go (dest_x, dest_y) /*To go at a point and while shoot if see a enemy*/
int dest_x, dest_y;
{
    int course;
    course = plot_course(dest_x,dest_y);
    while(distance(loc_x(),loc_y(),dest_x,dest_y) > 50){
        drive(course,100);
        fire();
    }
    while (speed() > 0){
        drive(course,0);
        fire();
    }
}
distance(x1,y1,x2,y2) /*Calcolate a distance*/
int x1, y1, x2, y2, d;
{
    int x, y;
    x = x1 - x2;
    y = y1 - y2;
    d = sqrt((x*x) + (y*y));
    return(d);
}
plot_course(xx,yy) /*Calcolate a angle for go to a determinate point*/
int xx, yy;
{
    int d;
    int x,y;
    int scale;
    int curx, cury;
    scale = 100000;  /* scale for trig functions */
    curx = loc_x();
    cury = loc_y();
    x = curx - xx;
    y = cury - yy;
    if (x == 0) {
        if (yy > cury){
            d = 90;
        }
        else{
            d = 270;
        }
    }
    else {
        if (yy < cury) {
            if (xx > curx){
                d = 360 + atan((scale * y) / x);
            }
            else{
                d = 180 + atan((scale * y) / x);
            }
        } 
        else {
            if (xx > curx){
                d = atan((scale * y) / x);
            }
            else{
                d = 180 + atan((scale * y) / x);
            }
        }
    }
    return (d);
}