/* Confronto dei movimenti: fa a playermove() dell'originale (Open Adventure) le stesse
 * domande del comando $PROVA della versione in ZIL (giochi/colossal/prova.zil).
 * Si compila al posto di main.c, che viene incluso qui: serve la sua playermove(). */
#define rspeak t_rspeak
#define randrange t_randrange
#define main main_originale
#include "main.c"
#undef main

static int caso;
void t_rspeak(vocab_t m, ...) { printf("#%d ", (int)m); }
int32_t t_randrange(int32_t n) { (void)n; return caso; }

static void metti(int o, int dove, int l) {
	int era = game.objects[o].place == CARRIED;
	game.objects[o].place = dove == 1 ? CARRIED : dove == 2 ? l : 0;
	game.objects[o].fixed = 0;
	game.holdng += (dove == 1) - era;
}
static void una(int l, int m) {
	game.loc = l;
	int e = game.objects[EMERALD].place, h = game.holdng;
	printf("%d %d ", l, m);
	playermove(m);
	printf("%d%s\n", (int)game.newloc, e != game.objects[EMERALD].place ? " s" : "");
	game.objects[EMERALD].place = e;
	game.holdng = h;
}
/* Il ponte del troll è logica, non solo movimento: si confronta a parte. */
static int ponte(int l, int m) {
	return (l == LOC_SWCHASM || l == LOC_NECHASM) &&
	       (m == 41 || m == 42 || m == 68 || m == (l == LOC_SWCHASM ? 47 : 49));
}
static int rive(int l, int d) { return l + d == LOC_SWCHASM + LOC_NECHASM && (l == LOC_SWCHASM || l == LOC_NECHASM); }
static void luogo(int l) {
	for (int m = 1; m <= 75; m++) {
		if (m == LOOK || m == BACK) continue;
		if (ponte(l, m)) continue;
		una(l, m);
	}
}
static void tutti(void) { for (int l = 1; l < NLOCATIONS; l++) luogo(l); }
static int dipende(int l, int o) {
	for (int t = tkey[l];; t++) {
		if (travel[t].condtype >= cond_carry && travel[t].condarg1 == o) return 1;
		if (travel[t].stop) return 0;
	}
}
int main(void) {
	initialise();
	for (int i = 1; i < NOBJECTS; i++) {
		game.objects[i].place = game.objects[i].fixed = 0;
		game.objects[i].prop = 0;
	}
	puts("A"); caso = 0; tutti();
	puts("B"); caso = 99; tutti();
	puts("C"); metti(LAMP, 1, 0); tutti(); metti(LAMP, 0, 0);
	for (int o = 1; o < NOBJECTS; o++)
		for (int l = 1; l < NLOCATIONS; l++) {
			if (!dipende(l, o)) continue;
			for (int n = 0; n < 24; n++) {
				caso = n < 12 ? 0 : 99;
				printf("D %d %d %d %d\n", o, caso, n / 4 % 3, n % 4);
				metti(o, n / 4 % 3, l);
				game.objects[o].prop = n % 4;
				luogo(l);
			}
			metti(o, 0, 0);
			game.objects[o].prop = 0;
		}
	caso = 0;
	puts("E");
	for (int l = 1; l < NLOCATIONS; l++)
		for (int d = 1; d < NLOCATIONS; d++) {
			if (FORCED(d) || rive(l, d)) continue;
			game.oldloc = d; game.oldlc2 = 1;
			printf("%d ", d); una(l, BACK);
		}
	puts("F");
	for (int d = 1; d < NLOCATIONS; d++) {
		travelop_t t = travel[tkey[d]];
		if (!FORCED(d) || t.desttype != dest_goto || !t.destval) continue;
		for (int s = 1; s < NLOCATIONS; s++) {
			game.oldloc = d; game.oldlc2 = s;
			printf("%d %d ", d, s); una(t.destval, BACK);
		}
	}
	puts("FINE");
	return 0;
}
