// Presentation site of CramptoGame
// The rules below are a copy of the rules of the game (core/autoload/game_manager.gd, models/*.gd):
// if a rule changes in the game, it must be changed here too
"use strict";

// ---------- Rules of the game ----------

const RULES = {
  SEMESTER_WEEKS: 16,
  IMPREVUS_PER_WEEK: 2,
  MAX_WORK_SLOTS: 3,
  RENT_FREQUENCY: 4,
  CROUS_MAX_ABSENCES: 4,
  MERIT_REVIEW_WEEK: 8,
  MERIT_MIN_SCORE: 12,
  MERIT_REDUCED_RATE: 0.5,
  PERMIT_FILE_EVENINGS: 1,
  PERMIT_FILE_EVENINGS_FRENCH: 2,
  PERMIT_DELAY_WEEKS: 1,
  DEPRESSION_THRESHOLD: 20,
  MAX_MOOD: 100,
  PASS_SCORE: 10,
  MAX_SCORE: 20,
  KNOWLEDGE_PER_POINT: 5,
  SCHOOL_CLOSE_MARGIN: 2,
  WEEKLY_DECAY: 0.5,
  KNOWLEDGE_BASE: 40,
  KNOWLEDGE_FORGET_RATE: 0.5,
  HABIT_RETURN_RATE: 0.25,
  ABSENCE_LOSS: -0.04,
  JOB_PAY: 45,
  PREFECTURE_PRICE: 75,
};

const STAT_NAMES = {
  knowledge: "Connaissances", methodology: "Méthodologie", attendance: "Assiduité",
  social: "Vie sociale", leisure: "Loisirs", sleep: "Sommeil",
};
const MULTIPLIERS = ["methodology", "attendance", "sleep"];
const SCHOOL_STATS = ["knowledge", "methodology", "attendance"];
const MOOD_STATS = ["social", "leisure", "sleep"];
const MOBILITY_NAMES = ["Natif", "Mobilité pré-bac", "Mobilité post-bac"];
const MOBILITY_TEXTS = [
  "Ils ont grandi et fait toute leur scolarité en France.",
  "Venus en France enfants, ils ont passé le bac ici.",
  "Venus en France après le bac, pour leurs études.",
];
const DAY_NAMES = ["Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi", "Samedi", "Dimanche"];
const CATEGORY_KEYS = {
  Cours: "cours", "Révisions": "revisions", Travail: "travail", Administratif: "administratif",
  Loisirs: "loisirs", Repos: "repos", Famille: "famille",
};
const WEEKEND_ACTIVITIES = [
  { name: "Réviser", object: "Les livres", effects: [["knowledge", 2], ["leisure", -2]] },
  { name: "Sortir", object: "La veste", effects: [["social", 5], ["leisure", 2], ["sleep", -0.03]] },
  { name: "Se reposer", object: "Le lit", effects: [["sleep", 0.05], ["leisure", 1]] },
];

// What makes each character different, and an advice, the same as in the documentation
const CHARACTER_NOTES = {
  1: { differences: ["Le meilleur élève au départ : 16,2/20 de scolarité.", "Il vit chez ses parents, près de la fac : pas de loyer.", "Peu d'argent de côté (300 €) : un imprévu à payer pèse vite, les livraisons aident.", "La famille compte sur lui le soir : « Aider à la maison » remplace l'appel."], advice: "Aller en cours, garder du temps pour le moral, et livrer quelques repas si un imprévu vide le porte-monnaie." },
  2: { differences: ["Le plus gros budget : 1 500 € mis de côté avec ses jobs d'été, et pas de loyer.", "Le meilleur moral au départ : 52,5.", "Une scolarité correcte (13,2/20), à entretenir en allant en cours.", "La famille compte sur elle le soir : « Aider à la maison » remplace l'appel."], advice: "Aller en cours et réviser régulièrement : l'argent n'est pas un souci, la scolarité oui." },
  3: { differences: ["Famille d'accueil : ses parents en paient une partie, il lui reste 200 € à payer toutes les 4 semaines.", "Un job fixe le soir (45 €), sans limite d'heures : elle est citoyenne de l'UE.", "Pas de titre de séjour à renouveler.", "Une scolarité de départ juste (11,6/20), et une famille loin : ses amis d'ici comptent plus."], advice: "Prendre 1 ou 2 services par semaine pour payer la famille d'accueil, sans sacrifier les cours." },
  4: { differences: ["La même situation qu'Elena (famille d'accueil, job fixe), mais hors UE.", "Hors UE : 3 travaux par semaine au plus, pour payer 200 € toutes les 4 semaines.", "Titre de séjour avant la fin de la semaine 10 : ses parents envoient le dossier, à lui d'aller à la préfecture (75 €).", "Loin de sa famille : ses amis d'ici comptent plus."], advice: "Aller à la préfecture tôt, garder 75 € pour le timbre fiscal, et travailler 2 soirs par semaine." },
  5: { differences: ["Colocation : 250 € à payer toutes les 4 semaines, après l'aide au logement.", "La langue : le cours ne lui donne que +1 en connaissances, et réviser lui coûte plus de loisirs.", "Le titre de séjour le plus urgent, à faire seul : fin de la semaine 6, et deux soirs de dossier.", "Hors UE : 3 livraisons par semaine au plus, à 35 €."], advice: "Commencer le dossier dès la semaine 1, aller en cours tous les matins, et livrer 2 ou 3 repas par semaine." },
  6: { differences: ["Colocation : 250 € à payer toutes les 4 semaines, avec seulement 500 € au départ.", "Citoyenne de l'UE : pas de titre de séjour, pas de limite de travail.", "Pas de job fixe : elle doit livrer des repas, plus souvent que tous les autres.", "Le moral le plus bas au départ (30), loin de sa famille."], advice: "Livrer 2 ou 3 repas par semaine, sortir pour tenir le moral, et aller en cours tous les matins." },
};

// Situations of the comparison, the same as in the documentation
const COMPARE_SITUATIONS = [
  {
    name: "Ne jamais travailler",
    intro: "Aucun travail ni achat du semestre, aucun imprévu payé : l'argent à la fin.",
    results: { 1: ["300 € à la fin : pas de loyer.", "good"], 2: ["1 500 € à la fin : pas de loyer.", "good"], 3: ["Défaite « loyer » en semaine 12 : 200 € à payer toutes les 4 semaines.", "bad"], 4: ["Défaite « loyer » en semaine 12, préfecture payée.", "bad"], 5: ["Défaite « loyer » en semaine 12, préfecture payée.", "bad"], 6: ["Défaite « loyer » en semaine 12.", "bad"] },
  },
  {
    name: "Le logement",
    intro: "Où il vit, et ce qu'il paie toutes les 4 semaines.",
    results: { 1: ["Chez ses parents, près de la fac : 0 €.", "good"], 2: ["Chez ses parents : 0 €.", "good"], 3: ["Famille d'accueil : 450 €, dont 250 € payés par ses parents.", ""], 4: ["Famille d'accueil : 450 €, dont 250 € payés par ses parents.", ""], 5: ["Colocation : 450 €, dont 200 € d'aide au logement.", "bad"], 6: ["Colocation : 450 €, dont 200 € d'aide au logement.", "bad"] },
  },
  {
    name: "Travailler 5 soirs",
    intro: "Vouloir travailler tous les soirs de la semaine.",
    results: { 1: ["5 livraisons : 175 €.", "good"], 2: ["5 livraisons : 175 €.", "good"], 3: ["5 services : 225 €.", "good"], 4: ["3 services au plus (hors UE) : 135 €.", "bad"], 5: ["3 livraisons au plus (hors UE) : 105 €.", "bad"], 6: ["5 livraisons : 175 € (citoyenne de l'UE).", "good"] },
  },
  {
    name: "Aller en cours",
    intro: "Le même choix du matin.",
    results: { 1: ["Connaissances +2, Assiduité +0,01, Sommeil −0,01.", ""], 2: ["Effets normaux.", ""], 3: ["Effets normaux.", ""], 4: ["Effets normaux.", ""], 5: ["Le prof parle vite : Connaissances +1 seulement.", "bad"], 6: ["Effets normaux.", ""] },
  },
  {
    name: "Le soir en famille",
    intro: "La carte « Famille » du soir.",
    results: { 1: ["Aider à la maison : Vie sociale +2, Loisirs −1.", "bad"], 2: ["Aider à la maison : Vie sociale +2, Loisirs −1.", "bad"], 3: ["Appeler ta famille : Vie sociale +2, Loisirs +1.", ""], 4: ["Appeler ta famille : Vie sociale +2, Loisirs +1.", ""], 5: ["Appeler ta famille : Vie sociale +2, Loisirs +1.", ""], 6: ["Appeler ta famille : Vie sociale +2, Loisirs +1.", ""] },
  },
  {
    name: "Sortir avec des amis",
    intro: "Un verre en terrasse avec la promo, −15 €.",
    results: { 1: ["Vie sociale +3.", ""], 2: ["Vie sociale +3.", ""], 3: ["Loin de sa famille : Vie sociale +4.", "good"], 4: ["Loin de sa famille : Vie sociale +4.", "good"], 5: ["Loin de sa famille : Vie sociale +4.", "good"], 6: ["Loin de sa famille : Vie sociale +4.", "good"] },
  },
  {
    name: "Titre de séjour",
    intro: "Renouveler son titre de séjour.",
    results: { 1: ["Pas concerné : français.", "good"], 2: ["Pas concernée : française.", "good"], 3: ["Pas concernée : citoyenne de l'UE.", "good"], 4: ["Ses parents envoient le dossier en semaine 1 : à lui d'aller à la préfecture avant la fin de la semaine 10.", ""], 5: ["Seul : dossier en 2 soirs, préfecture avant la fin de la semaine 6.", "bad"], 6: ["Pas concernée : citoyenne de l'UE.", "good"] },
  },
];

const END_CARDS = [
  { title: "Victoire", isWin: true, reason: "Semestre validé : 13,2/20 de scolarité au dernier contrôle", background: "victory", advice: "Tu as su garder l'équilibre entre tes études, ton moral et ton budget tout au long du semestre. Bravo pour cette belle gestion de ta vie d'étudiant !", when: "Tous les contrôles du vendredi réussis jusqu'à la semaine 16 (sur les deux semestres en mode année)." },
  { title: "Défaite", reason: "Tu n'as pas pu payer ton loyer", background: "defeat_rent", advice: "Garde toujours de côté ce qui part toutes les 4 semaines. Attention aux abonnements de la boutique : ils sont prélevés en plus. Les petits boulots de la semaine aident à remplir la caisse.", when: "L'argent ne couvre pas un paiement des 4 semaines." },
  { title: "Défaite", reason: "Ta santé mentale a lâché", background: "defeat_depression", still: true, advice: "Ton moral dépend de ta vie sociale et de tes loisirs, multipliés par ton sommeil. Ne sacrifie pas tes nuits pour réviser et garde du temps pour tes amis et pour souffler. Et dans la vraie vie, si ça ne va pas, parles-en à un proche ou au service de santé de ta fac.", when: "Le moral passe sous 20, à n'importe quel moment." },
  { title: "Défaite", reason: "Au contrôle de la semaine 4, ta scolarité était de 8,1/20 : il fallait au moins 10/20", background: "defeat_school", advice: "Ta scolarité dépend de tes connaissances, multipliées par ta méthodologie et ton assiduité. Chaque semaine, on oublie une partie de ce qu'on a appris : aller en cours et réviser régulièrement la font remonter avant le contrôle du vendredi.", when: "La scolarité est sous 10/20 au contrôle d'un vendredi." },
  { title: "Défaite", reason: "Ton titre de séjour n'a pas été renouvelé à temps : tu as reçu une OQTF", background: "defeat_oqtf", advice: "Le renouvellement se fait en deux étapes : un dossier en ligne sur le site de l'ANEF, puis un rendez-vous à la préfecture au moins une semaine après. Commence dès le début du semestre et garde de quoi payer le timbre fiscal. Dans la vraie vie, la demande se fait 2 à 4 mois avant la fin du titre, et le service international de ta fac ou une association peuvent t'aider.", when: "Le titre de séjour n'est pas renouvelé à la fin de la semaine limite (Diego 6, Moussa 10)." },
];

const characters = GAME_DATA.characters;
const dayChoices = GAME_DATA.choices;

// ---------- Small helpers ----------

function escapeHtml(text) {
  return String(text).replace(/[&<>"]/g, (letter) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[letter]);
}

function clamp(value, low, high) {
  return Math.min(high, Math.max(low, value));
}

function isMultiplier(stat) {
  return MULTIPLIERS.includes(stat);
}

// "x1,20" for a multiplier, "57" for a gauge, like the game
function formatStat(stat, value) {
  return isMultiplier(stat) ? "x" + value.toFixed(2).replace(".", ",") : String(Math.trunc(value));
}

function formatEffect(stat, value) {
  const sign = value >= 0 ? "+" : "−";
  const amount = isMultiplier(stat) ? Math.abs(value).toFixed(2).replace(".", ",") : Math.abs(value);
  return STAT_NAMES[stat] + " " + sign + amount;
}

function formatMoney(amount, withPlus = true) {
  const sign = amount > 0 && withPlus ? "+" : amount < 0 ? "−" : "";
  return sign + Math.abs(amount) + " €";
}

function formatAverage(value) {
  return value.toFixed(1).replace(".", ",");
}

function characterById(id) {
  return characters.find((character) => character.id === id);
}

function portrait(character) {
  return "assets/characters/character" + character.id + ".png";
}

function randomInt(count) {
  return Math.floor(Math.random() * count);
}

// ---------- Game state and rules ----------

function newState(character) {
  return {
    week: 1, semester: 1, money: character.startingMoney, stats: { ...character.stats },
    workSlots: 0, skipped: 0, isSuspended: false, isReduced: false, scores: [],
    fileEvenings: 0, fileWeek: 0, isPermitRenewed: false, inventory: {},
  };
}

function isMet(type, character, state) {
  switch (type) {
    case "NONE": return true;
    case "HAS_RESIDENCE_PERMIT":
    case "HAS_WORK_LIMIT": return character.nationality === 2;
    case "IS_EU_CITIZEN": return character.nationality === 1;
    case "IS_FRENCH": return character.nationality === 0;
    case "PAYS_OWN_RENT": return character.rentPayer === 0;
    case "RENT_PAID_BY_PARENTS": return character.rentPayer === 1;
    case "LIVES_WITH_PARENTS": return character.rentPayer === 2;
    case "LIVES_IN_HOST_FAMILY": return character.rentPayer === 3;
    case "PERMIT_FILE_BY_PARENTS": return character.permitFileByParentsWeek > 0;
    case "HAS_JOB": return character.hasJob;
    case "HAS_CROUS_SCHOLARSHIP": return character.scholarship === 1;
    case "HAS_MERIT_SCHOLARSHIP": return character.scholarship === 2;
    case "IS_LEARNING_FRENCH": return character.isLearningFrench;
    case "IS_FAMILY_ABROAD": return character.isFamilyAbroad;
    case "HAS_LONG_COMMUTE": return character.hasLongCommute;
    case "CAN_WORK_MORE": return character.nationality !== 2 || state.workSlots < RULES.MAX_WORK_SLOTS;
  }
  return false;
}

function missingReason(type, character) {
  switch (type) {
    case "HAS_RESIDENCE_PERMIT":
      return character.nationality === 1 ? "Les citoyens de l'UE n'ont pas besoin de titre de séjour." : "Réservé aux étudiants qui ont un titre de séjour.";
    case "HAS_JOB": return "Tu n'as pas de job fixe.";
    case "CAN_WORK_MORE": return "Limite d'heures de travail atteinte cette semaine (" + RULES.MAX_WORK_SLOTS + " services).";
    case "LIVES_WITH_PARENTS": return "Tu ne vis pas chez tes parents.";
    case "IS_FAMILY_ABROAD": return "Ta famille vit en France.";
  }
  return "Pas possible dans ta situation.";
}

// The version of a choice for this character: name, texts, money and effects
function viewChoice(choice, character, state) {
  const variant = (choice.variants || []).find((item) => isMet(item.condition, character, state)) || null;
  return {
    name: variant && variant.name ? variant.name : choice.name,
    description: variant && variant.description ? variant.description : choice.description,
    explanation: variant && variant.explanation ? variant.explanation : choice.explanation,
    money: variant && variant.ownEffects ? variant.money : choice.money,
    effects: variant && variant.ownEffects ? variant.effects : choice.effects,
    variant: variant,
  };
}

// True when the variant really changes the choice for this character (the badge of the cards)
function isPersonalVariant(variant) {
  if (!variant) return false;
  return variant.ownEffects || variant.name !== "" || variant.description !== ""
    || variant.condition === "HAS_CROUS_SCHOLARSHIP";
}

function permitFileEvenings(character) {
  return character.isLearningFrench ? RULES.PERMIT_FILE_EVENINGS_FRENCH : RULES.PERMIT_FILE_EVENINGS;
}

function permitReason(step, character, state) {
  if (character.permitWeek === 0) return "";
  if (state.isPermitRenewed) return "Ton titre de séjour est déjà renouvelé.";
  if (step === 1 && state.fileWeek > 0) return "Ton dossier est déjà envoyé.";
  if (step === 2) {
    if (state.fileWeek === 0 && character.permitFileByParentsWeek > 0) return "Tes parents n'ont pas encore envoyé ton dossier en ligne.";
    if (state.fileWeek === 0 && state.fileEvenings > 0) {
      return "Termine d'abord ton dossier en ligne (" + state.fileEvenings + "/" + permitFileEvenings(character) + " soirs).";
    }
    if (state.fileWeek === 0) return "Envoie d'abord ton dossier en ligne (le soir).";
    if (state.week < state.fileWeek + RULES.PERMIT_DELAY_WEEKS) return "Ton rendez-vous est la semaine prochaine.";
  }
  return "";
}

// Reason why the choice cannot be made, empty when it can (same order as the game)
function lockedReason(choice, character, state) {
  for (const condition of choice.conditions || []) {
    if (!isMet(condition, character, state)) return missingReason(condition, character);
  }
  if (choice.permitStep) {
    const reason = permitReason(choice.permitStep, character, state);
    if (reason) return reason;
  }
  if (choice.item && !(state.inventory[choice.item] > 0)) return "Il te faut : " + choice.item + " (boutique).";
  const price = -viewChoice(choice, character, state).money;
  if (price > 0 && state.money < price) return "Pas assez d'argent : il te faut " + price + " €.";
  return "";
}

function isAbsence(choice, slot) {
  return slot === "morning" && choice.category && choice.category !== "Cours";
}

function choiceEffects(choice, character, state, slot) {
  const effects = viewChoice(choice, character, state).effects.slice();
  if (slot && isAbsence(choice, slot)) effects.push(["attendance", RULES.ABSENCE_LOSS]);
  return effects;
}

function statsAfter(stats, effects) {
  const result = { ...stats };
  for (const [stat, value] of effects) {
    result[stat] = isMultiplier(stat) ? clamp(result[stat] + value, 0.5, 2) : clamp(result[stat] + value, 0, 100);
  }
  return result;
}

// School score out of 20, like FridayTest.get_score(): the knowledge, multiplied by the mean of the methodology and the attendance, divided by 5
function schoolScore(stats) {
  return clamp((stats.knowledge * ((stats.methodology + stats.attendance) / 2)) / RULES.KNOWLEDGE_PER_POINT, 0, RULES.MAX_SCORE);
}

// The score is rounded like it is written, so a score shown as "10,0" always passes the test
function isPassing(score) {
  return Math.round(score * 10) / 10 >= RULES.PASS_SCORE;
}

function formatScore(score) {
  return formatAverage(Math.round(score * 10) / 10);
}

function mood(stats) {
  return clamp(((stats.social + stats.leisure) / 2) * stats.sleep, 0, 100);
}

function scholarshipName(character, state) {
  let name = character.scholarship === 1 ? "Bourse CROUS" : character.scholarship === 2 ? "Bourse au mérite" : "Aide au logement (CAF)";
  if (state && state.isSuspended) name += " (suspendue)";
  else if (state && state.isReduced) name += " (réduite)";
  return name;
}

// The lines paid and earned every 4 weeks, like the money tag of the game
function monthlyLines(character, state) {
  const lines = [];
  if (character.rentPayer === 0) lines.push(["Loyer", -character.rent]);
  if (character.rentPayer === 1) lines.push(["Loyer", -character.rent], ["Loyer payé par tes parents", character.rent]);
  if (character.rentPayer === 2) lines.push(character.rent > 0 ? ["Participation à la maison", -character.rent] : ["Loyer (chez tes parents)", 0]);
  if (character.rentPayer === 3) lines.push(["Famille d'accueil", -character.rent]);
  if (character.scholarshipAmount > 0) {
    let amount = character.scholarshipAmount;
    if (state && state.isSuspended) amount = 0;
    else if (state && state.isReduced) amount = Math.round(amount * RULES.MERIT_REDUCED_RATE);
    lines.push([scholarshipName(character, state), amount]);
  }
  if (character.familySupport > 0) lines.push([character.rentPayer === 3 ? "Part payée par tes parents" : "Virement de tes parents", character.familySupport]);
  return lines;
}

function monthlyBalance(character, state) {
  return monthlyLines(character, state).reduce((total, line) => total + line[1], 0);
}

// The rules of the situation of a character, like the briefing
function rulesOf(character) {
  const rules = [];
  if (character.rentPayer === 1) rules.push("Tes parents paient ton loyer : travailler n'est pas une obligation.");
  if (character.rentPayer === 2) rules.push("Tu vis en famille : le soir, on compte aussi sur toi.");
  if (character.rentPayer === 3) rules.push("Famille d'accueil : tes parents en paient une partie, le reste est pour toi.");
  if (character.scholarship === 3) rules.push("Colocation : l'aide au logement paie une partie du loyer, le reste est pour toi.");
  if (character.hasJob) rules.push("Job fixe le soir : " + RULES.JOB_PAY + " € par service.");
  if (character.nationality === 2) rules.push("Hors UE : " + RULES.MAX_WORK_SLOTS + " travaux au plus par semaine.");
  if (character.scholarship === 1) rules.push("Bourse CROUS : suspendue jusqu'à la fin du semestre au " + RULES.CROUS_MAX_ABSENCES + "e cours séché.");
  if (character.scholarship === 2) rules.push("Bourse au mérite : " + RULES.MERIT_MIN_SCORE + "/20 de scolarité exigée au contrôle de la semaine " + RULES.MERIT_REVIEW_WEEK + ", sinon elle baisse de moitié.");
  if (character.hasLongCommute) rules.push("Une heure de trajet : chaque cours te coûte du sommeil.");
  if (character.isLearningFrench) rules.push("Tu apprends le français : réviser et remplir des papiers te prend plus de temps.");
  if (character.permitWeek > 0 && character.permitFileByParentsWeek > 0) {
    rules.push("Titre de séjour : il expire fin semaine " + character.permitWeek + ". Tes parents envoient ton dossier en ligne en semaine " + character.permitFileByParentsWeek + " : à toi d'aller à la préfecture un matin, une semaine après au moins (" + RULES.PREFECTURE_PRICE + " €). Sinon, OQTF.");
  } else if (character.permitWeek > 0) {
    rules.push("Titre de séjour : il expire fin semaine " + character.permitWeek + ". Dossier en ligne (" + (character.isLearningFrench ? "deux soirs" : "un soir") + "), puis préfecture un matin, une semaine après au moins (" + RULES.PREFECTURE_PRICE + " €). Sinon, OQTF.");
  } else if (character.nationality === 1) {
    rules.push("Citoyens de l'UE : pas de titre de séjour à renouveler.");
  }
  rules.push("Sans argent pour payer, la partie s'arrête.");
  return rules;
}

// Choices of a moment of the day. With a character, the choices removed from their evening are left out
// (the characters who have a job do not see the meal delivery in the evening)
function slotChoices(slot, character, state) {
  return dayChoices.filter((choice) => {
    if (slot === "morning") return choice.morning;
    if (!choice.evening) return false;
    return !character || !(choice.eveningHiddenConditions || []).some((condition) => isMet(condition, character, state));
  });
}

// ---------- Pieces of interface ----------

function moodColor(value) {
  if (value < RULES.DEPRESSION_THRESHOLD) return "#ff5959";
  if (value < RULES.DEPRESSION_THRESHOLD + 10) return "#ffa633";
  return "#4cd964";
}

function schoolColor(value) {
  if (!isPassing(value)) return "#ff5959";
  if (value < RULES.PASS_SCORE + RULES.SCHOOL_CLOSE_MARGIN) return "#ffa633";
  return "#4cd964";
}

function barPercent(stat, value) {
  return isMultiplier(stat) ? ((value - 0.5) / 1.5) * 100 : value;
}

// One small bar of a stat, with "before → after" in orange when a choice changes it
function statRow(stat, value, after) {
  const changed = after !== undefined && formatStat(stat, after) !== formatStat(stat, value);
  const text = changed ? formatStat(stat, value) + " → " + formatStat(stat, after) : formatStat(stat, value);
  const width = barPercent(stat, changed ? after : value);
  return '<div class="score-row sub"><span>' + STAT_NAMES[stat] + '</span><div class="bar"><div class="fill" style="width:' + width
    + "%;" + (changed ? "background:var(--stat-orange)" : "") + '"></div></div><span class="value ' + (changed ? "change" : "") + '">' + text + "</span></div>";
}

// The two scores of the game with their stats, like the panel of the game: "12,5 / 20" and "80 / 100"
// The white mark of each bar is the minimum: 10/20 at the Friday test, 20 for the mood
function scoresHtml(stats, after) {
  const schoolBefore = schoolScore(stats);
  const schoolAfter = after ? schoolScore(after) : schoolBefore;
  const schoolText = after && formatScore(schoolAfter) !== formatScore(schoolBefore) ? formatScore(schoolBefore) + " → " + formatScore(schoolAfter) : formatScore(schoolBefore);
  const moodBefore = mood(stats);
  const moodAfter = after ? mood(after) : moodBefore;
  const moodText = (after && Math.trunc(moodAfter) !== Math.trunc(moodBefore) ? Math.trunc(moodBefore) + " → " + Math.trunc(moodAfter) : Math.trunc(moodBefore));
  let html = '<div class="score"><div class="score-row main"><span>Scolarité</span><div class="bar"><div class="fill" style="width:'
    + (schoolAfter / RULES.MAX_SCORE) * 100 + "%;background:" + schoolColor(schoolAfter) + '"></div><div class="threshold" style="left:' + (RULES.PASS_SCORE / RULES.MAX_SCORE) * 100
    + '%"></div></div><span class="value" style="color:' + schoolColor(schoolAfter) + '">' + schoolText + ' <span class="limit">/ ' + RULES.MAX_SCORE + "</span></span></div>";
  for (const stat of SCHOOL_STATS) html += statRow(stat, stats[stat], after ? after[stat] : undefined);
  html += '</div><div class="score"><div class="score-row main"><span>Moral</span><div class="bar"><div class="fill" style="width:' + moodAfter
    + "%;background:" + moodColor(moodAfter) + '"></div><div class="threshold" style="left:' + RULES.DEPRESSION_THRESHOLD + '%"></div></div><span class="value" style="color:'
    + moodColor(moodAfter) + '">' + moodText + ' <span class="limit">/ ' + RULES.MAX_MOOD + "</span></span></div>";
  for (const stat of MOOD_STATS) html += statRow(stat, stats[stat], after ? after[stat] : undefined);
  return html + "</div>";
}

// Card of a choice: category, name, cost or item, grey with the reason when it is not possible
function cardHtml(choice, character, state, index, reason) {
  const view = viewChoice(choice, character, state);
  const key = CATEGORY_KEYS[choice.category];
  let cost = "";
  if (!reason && view.money < 0) cost = '<div class="card-cost loss">' + formatMoney(view.money) + "</div>";
  if (!reason && view.money > 0) cost = '<div class="card-cost gain">' + formatMoney(view.money) + "</div>";
  if (!reason && choice.item) cost = '<div class="card-cost item">' + escapeHtml(choice.item) + "</div>";
  const category = key ? '<div class="card-category" style="color:var(--cat-' + key + ')"><img class="pixel" src="assets/icons/category_' + key + '.png" alt="">' + escapeHtml(choice.category) + "</div>" : "";
  const locked = reason ? '<div class="stamp">Indisponible</div><div class="reason">' + escapeHtml(reason) + "</div>" : "";
  const badge = !reason && isPersonalVariant(view.variant) ? '<span class="variant-badge">sa version</span>' : "";
  return '<button class="card ' + (reason ? "locked" : "") + '" data-index="' + index + '" style="animation-delay:' + index * 0.06 + 's">'
    + badge + category + '<div class="card-name">' + escapeHtml(view.name) + "</div>" + cost + locked + "</button>";
}

// Window of the details of a choice, like the confirmation window of the game
function openChoiceWindow(choice, character, state, slot, onConfirm) {
  const view = viewChoice(choice, character, state);
  const effects = choiceEffects(choice, character, state, slot);
  const after = statsAfter(state.stats, effects);
  const key = CATEGORY_KEYS[choice.category];
  let text = "<p>" + escapeHtml(view.description) + "</p>";
  if (slot && isAbsence(choice, slot)) {
    text += '<p><span class="absence">Absence en cours :</span> Ce choix compte comme un cours séché, ton assiduité baisse.';
    if (character.scholarship === 1 && !state.isSuspended) {
      const absences = state.skipped + 1;
      text += absences >= RULES.CROUS_MAX_ABSENCES
        ? ' <span class="absence">Ce serait ton ' + absences + "e cours séché ce semestre : ta bourse CROUS serait suspendue jusqu'à la fin du semestre.</span>"
        : " Ce serait ton " + (absences === 1 ? "1er" : absences + "e") + " cours séché ce semestre : au " + RULES.CROUS_MAX_ABSENCES + "e, ta bourse CROUS est suspendue.";
    }
    text += "</p>";
  }
  if (view.explanation) text += '<p><span class="why">Pourquoi :</span> ' + escapeHtml(view.explanation) + "</p>";
  if (choice.item) {
    text += choice.usedUp
      ? '<p><span class="why">Objet utilisé :</span> ' + escapeHtml(choice.item) + " (une unité disparaît).</p>"
      : '<p><span class="why">Objet :</span> ' + escapeHtml(choice.item) + " te sert, tu le gardes.</p>";
  }
  const money = view.money === 0
    ? state.money + " € (aucun changement)"
    : '<span class="' + (view.money > 0 ? "gain" : "loss") + '">' + state.money + " € → " + (state.money + view.money) + " €</span>";
  const price = view.money < 0 ? '<div class="price">Coût : ' + -view.money + " €</div>" : view.money > 0 ? '<div class="price" style="color:var(--green-pen)">Gain : ' + view.money + " €</div>" : "";
  const item = choice.item ? '<div class="price">Objet requis :<br>' + escapeHtml(choice.item) + "</div>" : "";
  const category = key ? '<div style="color:var(--cat-' + key + ');margin-top:8px">' + escapeHtml(choice.category.toUpperCase()) + "</div>" : "";
  const actions = onConfirm
    ? '<button class="button small" data-action="cancel"><span>Annuler</span></button><button class="button small" data-action="confirm"><span>Valider</span></button>'
    : '<button class="button small" data-action="cancel"><span>Fermer</span></button>';
  const modal = document.getElementById("modal");
  modal.innerHTML = '<div class="window"><div class="left-page paper"><span class="card-name">' + escapeHtml(view.name) + "</span>" + category + price + item
    + '</div><div class="right-page panel" style="margin:0"><h4>Description</h4><div class="text">' + text + "</div><h4>Porte-monnaie</h4><div class=\"text\">" + money + "</div>"
    + scoresHtml(state.stats, after) + '</div><div class="actions">' + actions + "</div></div>";
  modal.classList.add("open");
  modal.onclick = (event) => {
    const action = event.target.closest("[data-action]");
    if (event.target === modal || (action && action.dataset.action === "cancel")) modal.classList.remove("open");
    if (action && action.dataset.action === "confirm") {
      modal.classList.remove("open");
      onConfirm();
    }
  };
}

// ---------- Animated background ----------

// Time of the fade between two seasons, in milliseconds
const BACKGROUND_FADE_TIME = 1800;
// Time of one frame of the sprite sheets, like the game (0.08 s)
const BACKGROUND_FRAME_TIME = 80;

// Two layers: the new season fades in over the old one, so the picture never goes dark
const background = {
  layers: [document.getElementById("background-a"), document.getElementById("background-b")],
  names: ["bus_stop", ""],
  top: 0,
  wanted: "bus_stop",
  isFading: false,
  sheets: {},
  frame: 0,
};

function loadSheet(name) {
  if (!background.sheets[name]) {
    const image = new Image();
    image.src = "assets/backgrounds/" + name + ".png";
    background.sheets[name] = image;
  }
  return background.sheets[name];
}

function isLoaded(image) {
  return image.complete && image.naturalWidth > 0;
}

function drawLayer(index) {
  const name = background.names[index];
  if (!name) return;
  const image = loadSheet(name);
  if (!isLoaded(image)) return;
  const columns = 12;
  const frames = columns * Math.floor(image.naturalHeight / 270);
  const number = background.frame % frames;
  const context = background.layers[index].getContext("2d");
  context.imageSmoothingEnabled = false;
  context.drawImage(image, (number % columns) * 480, Math.floor(number / columns) * 270, 480, 270, 0, 0, 480, 270);
}

function drawBackground() {
  drawLayer(0);
  drawLayer(1);
  background.frame += 1;
}

function changeSeason(name) {
  background.wanted = name;
  fadeToWantedSeason();
}

// Fades the hidden layer in with the wanted season, then starts again if the reader scrolled meanwhile
function fadeToWantedSeason() {
  if (background.isFading || background.wanted === background.names[background.top]) return;
  const image = loadSheet(background.wanted);
  if (!isLoaded(image)) {
    image.addEventListener("load", fadeToWantedSeason, { once: true });
    return;
  }
  const next = 1 - background.top;
  const incoming = background.layers[next];
  const outgoing = background.layers[background.top];
  background.names[next] = background.wanted;
  drawLayer(next);
  outgoing.style.zIndex = "-3";
  incoming.style.zIndex = "-2";
  incoming.style.transition = "none";
  incoming.style.opacity = "0";
  void incoming.offsetWidth;
  incoming.style.transition = "opacity " + BACKGROUND_FADE_TIME + "ms ease-in-out";
  incoming.style.opacity = "1";
  background.top = next;
  background.isFading = true;
  // The old layer is hidden only once the new one covers it, so the picture never goes blank
  incoming.addEventListener("transitionend", () => {
    outgoing.style.opacity = "0";
    background.isFading = false;
    fadeToWantedSeason();
  }, { once: true });
}

function setupBackground() {
  background.layers[0].style.opacity = "1";
  // Load every season at the start, so a fade never waits for a picture
  document.querySelectorAll("section[data-season]").forEach((section) => loadSheet(section.dataset.season));
  setInterval(drawBackground, BACKGROUND_FRAME_TIME);
  const links = document.querySelectorAll("#nav a");
  const observer = new IntersectionObserver((entries) => {
    for (const entry of entries) {
      if (!entry.isIntersecting) continue;
      changeSeason(entry.target.dataset.season);
      for (const link of links) link.classList.toggle("current", link.getAttribute("href") === "#" + entry.target.id);
    }
  }, { rootMargin: "-45% 0px -45% 0px" });
  document.querySelectorAll("section[data-season]").forEach((section) => observer.observe(section));
}

// ---------- Principle: the three profiles ----------

function renderProfiles() {
  const container = document.getElementById("profiles");
  container.innerHTML = MOBILITY_NAMES.map((name, mobility) => {
    const faces = characters.filter((character) => character.mobility === mobility)
      .map((character) => '<img class="pixel" src="' + portrait(character) + '" alt="' + character.name + '" title="' + character.name + '" data-id="' + character.id + '">').join("");
    const names = characters.filter((character) => character.mobility === mobility).map((character) => character.name).join(" et ");
    return '<div class="profile column"><h3>' + name + '</h3><div class="faces">' + faces + '</div><p class="soft">' + MOBILITY_TEXTS[mobility] + "</p><p>" + names + "</p></div>";
  }).join("");
  container.addEventListener("click", (event) => {
    const face = event.target.closest("img[data-id]");
    if (!face) return;
    selectCharacter(Number(face.dataset.id));
    document.getElementById("personnages").scrollIntoView();
  });
}

// ---------- A week and a semester ----------

function chips(slot) {
  return slotChoices(slot).map((choice) => '<span class="mark" style="display:inline-block;margin:2px;font-size:12px;color:#fff;background:var(--cat-'
    + CATEGORY_KEYS[choice.category] + ')">' + escapeHtml(choice.name) + "</span>").join("");
}

function renderWeek(day) {
  const frieze = document.getElementById("week-frieze");
  frieze.innerHTML = DAY_NAMES.map((name, index) => '<button data-day="' + index + '" class="' + (index === day ? "active" : "") + '">' + name.slice(0, 3) + "</button>").join("");
  frieze.onclick = (event) => {
    const button = event.target.closest("button");
    if (button) renderWeek(Number(button.dataset.day));
  };
  const detail = document.getElementById("day-detail");
  if (day >= 5) {
    detail.innerHTML = '<div class="column"><div class="moment-title">Le week-end</div><p>Une activité dans la chambre, qui termine le week-end : <span class="tip">Réviser</span>, <span class="tip">Sortir</span> ou <span class="tip">Se reposer</span>. Avant, on peut passer à la <span class="tip">boutique</span> (ordinateur) et voir ses <span class="tip">résultats</span> (tableau).</p></div>'
      + '<div class="column"><div class="moment-title">Entre deux semaines</div><ol style="margin:0;padding-left:20px;font-size:14px"><li>Toutes les 4 semaines : paiement (sinon défaite « loyer »).</li><li>Date limite du titre de séjour (sinon OQTF).</li><li>Après la semaine 16 : victoire (ou second semestre en mode année).</li><li>Le temps efface un peu les stats, puis le moral est vérifié.</li><li>Nouvelle semaine, nouveaux objets en boutique.</li></ol></div>';
    return;
  }
  const morning = '<div class="column"><div class="moment-title">' + DAY_NAMES[day] + " matin</div>" + chips("morning")
    + '<p style="margin-top:10px;font-size:13px">Tout choix qui n\'est pas <span class="tip">Aller en cours</span> est une <span class="absence">absence</span> : l\'assiduité baisse.</p></div>';
  const friday = day === 4 ? '<div class="column" style="grid-column:1 / -1"><div class="moment-title">Vendredi après-midi : le contrôle</div><p style="margin:0">Le contrôle vérifie la scolarité : elle reste cachée jusqu\'au clic sur « Passer le contrôle », puis elle s\'écrit sur la copie avec le tampon <span class="gain">Réussi</span> ou <span class="loss">Échec</span>. Sous 10/20, la partie s\'arrête : échec scolaire.</p></div>' : "";
  const evening = '<div class="column"><div class="moment-title">' + DAY_NAMES[day] + " soir</div>" + chips("evening")
    + '<p style="margin-top:10px;font-size:13px">Le soir, un voile bleu tombe sur le décor. Avant chaque choix, un <span class="tip">imprévu</span> peut arriver (2 par semaine).</p></div>';
  detail.innerHTML = day === 4 ? morning + evening + friday : morning + evening;
  if (day === 0) detail.insertAdjacentHTML("afterbegin", '<p style="grid-column:1 / -1;margin:0;text-align:center" class="soft">Lundi matin : l\'animation « Semaine X » ouvre la semaine.</p>');
}

function renderSemester(id) {
  const character = characterById(id);
  const tabs = document.getElementById("semester-tabs");
  tabs.innerHTML = characters.map((item) => '<button class="tab ' + (item.id === id ? "active" : "") + '" data-id="' + item.id + '">' + item.name + "</button>").join("");
  tabs.onclick = (event) => {
    const button = event.target.closest("button");
    if (button) renderSemester(Number(button.dataset.id));
  };
  const balance = monthlyBalance(character, null);
  let html = "";
  for (let week = 1; week <= RULES.SEMESTER_WEEKS; week += 1) {
    let marks = "";
    if (week % RULES.RENT_FREQUENCY === 0) marks += '<span class="mark pay">' + formatMoney(balance) + "</span>";
    if (character.scholarship === 2 && week === RULES.MERIT_REVIEW_WEEK) marks += '<span class="mark merit">12/20</span>';
    if (character.permitWeek === week) marks += '<span class="mark permit">titre</span>';
    if (week === RULES.SEMESTER_WEEKS) marks += '<span class="mark final">fin</span>';
    html += '<div class="week">S' + week + '<div class="marks">' + marks + "</div></div>";
  }
  document.getElementById("semester").innerHTML = html;
}

// ---------- Character select ----------

let selectedId = 1;
const idle = { frames: null, time: 0, nextBlink: 3, last: 0, canvas: null };

function renderThumbs() {
  const container = document.getElementById("thumbs");
  container.innerHTML = MOBILITY_NAMES.map((name, mobility) => '<div class="thumb-group"><span class="group-name">' + name + '</span><div class="row">'
    + characters.filter((character) => character.mobility === mobility).map((character) => '<button class="thumb" data-id="' + character.id + '" title="' + character.name + '"><img class="pixel" src="'
    + portrait(character) + '" alt="' + character.name + '"></button>').join("") + "</div></div>").join("");
  container.onclick = (event) => {
    const thumb = event.target.closest(".thumb");
    if (thumb) selectCharacter(Number(thumb.dataset.id));
  };
}

function selectCharacter(id) {
  selectedId = id;
  const character = characterById(id);
  const state = newState(character);
  document.querySelectorAll(".thumb").forEach((thumb) => thumb.classList.toggle("selected", Number(thumb.dataset.id) === id));
  document.getElementById("preview").innerHTML = '<div class="photo"><canvas id="idle" width="43" height="43"></canvas></div><div class="name">' + character.name
    + '</div><div class="profile-name">Profil : ' + MOBILITY_NAMES[character.mobility] + '</div><p class="description">' + escapeHtml(character.description) + "</p>";
  const sheet = new Image();
  sheet.src = "assets/characters/character" + id + "_idle.png";
  idle.frames = sheet;
  idle.canvas = document.getElementById("idle");
  idle.time = 0;

  document.getElementById("character-scores").innerHTML = "<h3>Statistiques de départ</h3>" + scoresHtml(state.stats)
    + '<p class="soft" style="margin:0">Scolarité = connaissances × moyenne de la méthodologie et de l\'assiduité ÷ 5. Il faut au moins ' + RULES.PASS_SCORE + "/20 à chaque contrôle du vendredi.</p>";

  const lines = monthlyLines(character, null);
  const total = lines.reduce((sum, line) => sum + line[1], 0);
  const notes = CHARACTER_NOTES[id];
  document.getElementById("character-situation").innerHTML = '<div class="grid grid-2"><div><h3>Ta situation</h3><div>Au départ : ' + character.startingMoney
    + " €</div><div>Toutes les 4 semaines :</div><table class=\"money-table\">" + lines.map((line) => "<tr><td>" + line[0] + ' :</td><td class="' + (line[1] > 0 ? "gain" : line[1] < 0 ? "loss" : "") + '">'
    + formatMoney(line[1]) + "</td></tr>").join("") + '<tr class="total"><td>Total :</td><td class="' + (total > 0 ? "gain" : total < 0 ? "loss" : "") + '">' + formatMoney(total)
    + '</td></tr></table><ul class="rules">' + rulesOf(character).map((rule) => "<li>" + escapeHtml(rule) + "</li>").join("") + '</ul></div><div><h3>Ce qui ' + (["Inès", "Elena", "Linh"].includes(character.name) ? "la" : "le")
    + ' rend différent' + (["Inès", "Elena", "Linh"].includes(character.name) ? "e" : "") + '</h3><ul class="rules">' + notes.differences.map((text) => "<li>" + escapeHtml(text) + "</li>").join("")
    + '</ul><p class="difference"><strong>Conseil :</strong> ' + escapeHtml(notes.advice) + "</p></div></div>";

  for (const slot of ["morning", "evening"]) {
    const choices = slotChoices(slot, character, state);
    const board = document.getElementById(slot + "-board");
    board.innerHTML = choices.map((choice, index) => cardHtml(choice, character, state, index, lockedReason(choice, character, state))).join("");
    board.onclick = (event) => {
      const card = event.target.closest(".card");
      if (!card || card.classList.contains("locked")) return;
      openChoiceWindow(choices[Number(card.dataset.index)], character, state, slot, null);
    };
  }
  if (!trial.hasStarted) startTrial(id);
}

function animateIdle(now) {
  const delta = idle.last ? (now - idle.last) / 1000 : 0;
  idle.last = now;
  if (idle.frames && idle.frames.complete && idle.canvas) {
    idle.time += delta;
    let frame = Math.floor(idle.time / 0.5) % 2;
    if (idle.time >= idle.nextBlink) {
      frame += 2;
      if (idle.time >= idle.nextBlink + 0.15) idle.nextBlink = idle.time + 2 + Math.random() * 3;
    }
    const context = idle.canvas.getContext("2d");
    context.imageSmoothingEnabled = false;
    context.clearRect(0, 0, 43, 43);
    context.drawImage(idle.frames, frame * 43, 0, 43, 43, 0, 0, 43, 43);
  }
  requestAnimationFrame(animateIdle);
}

// ---------- Trial week: the real rules, without the shop ----------

const trial = { hasStarted: false };

function startTrial(id) {
  const character = characterById(id);
  Object.assign(trial, {
    character, state: newState(character), day: 0, slot: "morning", imprevuSlots: [], seen: [], phase: "choice",
    event: null, isTestDone: false, score: null, log: [], end: null, weekLog: [], hasStarted: false,
  });
  document.getElementById("trial-name").textContent = character.name;
  const tabs = document.getElementById("trial-tabs");
  tabs.innerHTML = characters.map((item) => '<button class="tab ' + (item.id === id ? "active" : "") + '" data-id="' + item.id + '">' + item.name + "</button>").join("");
  tabs.onclick = (event) => {
    const button = event.target.closest("button");
    if (button) startTrial(Number(button.dataset.id));
  };
  startTrialWeek();
}

function startTrialWeek() {
  const state = trial.state;
  trial.day = 0;
  trial.slot = "morning";
  trial.isTestDone = false;
  trial.weekLog = [];
  state.workSlots = 0;
  // Like _check_permit_file_by_parents() of the game: on the chosen week, the parents send the online file
  if (trial.character.permitFileByParentsWeek > 0 && state.fileWeek === 0 && state.week >= trial.character.permitFileByParentsWeek) {
    state.fileWeek = state.week;
    trial.log.unshift("S" + state.week + " · Tes parents ont envoyé ton dossier en ligne.");
  }
  const slots = [...Array(10).keys()].sort(() => Math.random() - 0.5);
  trial.imprevuSlots = slots.slice(0, RULES.IMPREVUS_PER_WEEK);
  showTrialStep();
}

function slotIndex() {
  return trial.day * 2 + (trial.slot === "morning" ? 0 : 1);
}

function pickEvent() {
  let fresh = GAME_DATA.events.filter((event) => !trial.seen.includes(event.title));
  if (!fresh.length) {
    trial.seen = [];
    fresh = GAME_DATA.events;
  }
  const event = fresh[randomInt(fresh.length)];
  trial.seen.push(event.title);
  return event;
}

function showTrialStep() {
  if (trial.imprevuSlots.includes(slotIndex())) {
    trial.phase = "imprevu";
    trial.event = pickEvent();
  } else {
    trial.phase = "choice";
  }
  renderTrial();
}

function addLog(text) {
  trial.log.unshift("S" + trial.state.week + " · " + text);
  trial.weekLog.push(text);
}

function applyTrialChoice(choice, slot) {
  const { character, state } = trial;
  const view = viewChoice(choice, character, state);
  const effects = choiceEffects(choice, character, state, slot);
  state.money += view.money;
  state.stats = statsAfter(state.stats, effects);
  trial.hasStarted = true;
  addLog(view.name + (view.money ? " (" + formatMoney(view.money) + ")" : ""));
  if (slot) {
    if (isAbsence(choice, slot)) {
      state.skipped += 1;
      if (character.scholarship === 1 && state.skipped >= RULES.CROUS_MAX_ABSENCES && !state.isSuspended) {
        state.isSuspended = true;
        addLog("Bourse CROUS suspendue jusqu'à la fin du semestre.");
      }
    }
    if (choice.category === "Travail") state.workSlots += 1;
    if (choice.permitStep === 1) {
      state.fileEvenings += 1;
      if (state.fileEvenings >= permitFileEvenings(character)) {
        state.fileWeek = state.week;
        addLog("Dossier du titre de séjour envoyé.");
      }
    }
    if (choice.permitStep === 2) {
      state.isPermitRenewed = true;
      addLog("Titre de séjour renouvelé !");
    }
  }
  return mood(state.stats) >= RULES.DEPRESSION_THRESHOLD || endTrial("depression");
}

function nextTrialMoment() {
  if (trial.slot === "morning") {
    trial.slot = "evening";
    if (trial.day === 4 && !trial.isTestDone) {
      trial.phase = "test";
      trial.score = null;
      renderTrial();
      return;
    }
    showTrialStep();
    return;
  }
  trial.slot = "morning";
  trial.day += 1;
  if (trial.day < 5) {
    showTrialStep();
    return;
  }
  trial.phase = "weekend";
  renderTrial();
}

function endTrial(reason) {
  trial.phase = "end";
  trial.end = reason;
  renderTrial();
  return false;
}

// Lowers the stats a bit at the start of a new week, like _apply_weekly_decay() of the game
function applyWeeklyDecay(stats) {
  stats.social = clamp(stats.social - RULES.WEEKLY_DECAY, 0, 100);
  stats.leisure = clamp(stats.leisure - RULES.WEEKLY_DECAY, 0, 100);
  if (stats.knowledge > RULES.KNOWLEDGE_BASE) stats.knowledge -= (stats.knowledge - RULES.KNOWLEDGE_BASE) * RULES.KNOWLEDGE_FORGET_RATE;
  for (const stat of ["methodology", "attendance"]) stats[stat] = clamp(stats[stat] - (stats[stat] - 1) * RULES.HABIT_RETURN_RATE, 0.5, 2);
}

// End of the week, in the same order as start_next_week() of the game
function finishTrialWeek() {
  const { character, state } = trial;
  if (state.week % RULES.RENT_FREQUENCY === 0) {
    const balance = monthlyBalance(character, state);
    if (state.money + balance < 0) return endTrial("loyer");
    state.money += balance;
    addLog("Paiement des 4 semaines : " + formatMoney(balance));
  }
  if (character.scholarship === 2 && state.week === RULES.MERIT_REVIEW_WEEK && state.scores.length && state.scores[state.scores.length - 1] < RULES.MERIT_MIN_SCORE) {
    state.isReduced = true;
    addLog("Scolarité sous 12 au contrôle : bourse au mérite réduite de moitié.");
  }
  if (character.permitWeek > 0 && !state.isPermitRenewed && state.week >= character.permitWeek) return endTrial("oqtf");
  // Each Friday test was passed, otherwise the game would be over: at the end of the semester, it is validated
  if (state.week >= RULES.SEMESTER_WEEKS) return endTrial("victoire");
  state.week += 1;
  applyWeeklyDecay(state.stats);
  if (mood(state.stats) < RULES.DEPRESSION_THRESHOLD) return endTrial("depression");
  trial.phase = "summary";
  renderTrial();
  return true;
}

function trialHud() {
  const { character, state } = trial;
  const balance = monthlyBalance(character, state);
  const cost = -balance;
  const moneyClass = state.money < cost ? "low" : state.money < cost * 2 ? "medium" : "good";
  let moment = DAY_NAMES[trial.day] + " " + (trial.slot === "morning" ? "matin" : "soir");
  if (trial.phase === "test") moment = "Vendredi après-midi";
  if (["weekend", "summary"].includes(trial.phase)) moment = "Week-end";
  const today = ["weekend", "summary"].includes(trial.phase) ? 5 : trial.day;
  const frieze = DAY_NAMES.map((name, index) => {
    const isNow = today === 5 ? index >= 5 : index === today;
    return '<span class="' + (isNow ? "now" : index < today ? "done" : "") + '">' + name.slice(0, 3) + "</span>";
  }).join("");
  let situation = "";
  if (character.permitWeek > 0) {
    if (state.isPermitRenewed) situation += "Titre de séjour : <span style=\"color:var(--green-pen)\">renouvelé</span><br>";
    else {
      const left = character.permitWeek - state.week;
      const color = left <= 0 ? "var(--red-pen)" : left <= 2 ? "#d97309" : "var(--green-pen)";
      const step = state.fileWeek === 0 && character.permitFileByParentsWeek > 0 ? "dossier (tes parents)"
        : state.fileWeek === 0
        ? "dossier en ligne" + (permitFileEvenings(character) > 1 ? " " + state.fileEvenings + "/" + permitFileEvenings(character) : "")
        : state.week < state.fileWeek + 1 ? "préfecture sem. " + (state.fileWeek + 1) : "préfecture";
      situation += 'Titre de séjour : <span style="color:' + color + '">' + (left <= 0 ? "cette semaine" : "fin sem. " + character.permitWeek) + "</span><br>À faire : " + step + "<br>";
    }
  }
  if (character.scholarship === 1) {
    situation += "Bourse : " + (state.isSuspended ? '<span style="color:var(--red-pen)">suspendue</span>' : state.skipped + "/" + RULES.CROUS_MAX_ABSENCES + " absences");
  }
  if (character.scholarship === 2) {
    situation += "Bourse : " + (state.isReduced ? '<span style="color:var(--red-pen)">réduite</span>' : state.week > RULES.MERIT_REVIEW_WEEK ? "maintenue" : "scol. 12 en sem. 8");
  }
  return '<div class="hud"><div class="paper-tag">Semaine ' + state.week + "/" + RULES.SEMESTER_WEEKS + "<br>" + moment + '</div><div class="paper-tag hud-frieze">' + frieze
    + '</div><div><div class="paper-tag money-tag">Porte-monnaie : <span class="amount ' + moneyClass + '">' + state.money + " €</span><br>Par mois : <span class=\"" + (balance >= 0 ? "" : "loss") + "\" style=\"color:"
    + (balance >= 0 ? "var(--green-pen)" : "var(--red-pen)") + '">' + formatMoney(balance) + "</span></div>" + (situation ? '<div class="paper-tag situation-tag">' + situation + "</div>" : "") + "</div></div>";
}

function renderTrial() {
  const container = document.getElementById("trial");
  const { character, state } = trial;
  const isEvening = trial.slot === "evening" && ["choice", "imprevu"].includes(trial.phase);
  container.classList.toggle("night", isEvening);
  let stage = "";

  if (trial.phase === "imprevu") {
    const choices = trial.event.choices;
    stage = '<div class="stage-title paper-wide"><span class="imprevu-tag">Imprévu !</span>' + escapeHtml(trial.event.title) + '</div><div class="stage-description paper-wide">' + escapeHtml(trial.event.description)
      + '</div><div class="board" id="trial-board">' + choices.map((choice, index) => cardHtml(choice, character, state, index, lockedReason(choice, character, state))).join("") + "</div>";
  }
  if (trial.phase === "choice") {
    const choices = slotChoices(trial.slot, character, state);
    stage = '<div class="stage-title paper-wide">' + DAY_NAMES[trial.day] + " " + (trial.slot === "morning" ? "matin" : "soir") + '</div><div class="board" id="trial-board">'
      + choices.map((choice, index) => cardHtml(choice, character, state, index, lockedReason(choice, character, state))).join("") + "</div>";
  }
  if (trial.phase === "test") {
    stage = testCopyHtml(trial.score, testInfo(trial.score, state), "test-action", trial.score === null ? "Passer le contrôle" : "Continuer");
  }
  if (trial.phase === "weekend") {
    stage = '<div class="stage-title paper-wide">Week-end</div><p style="text-align:center">Choisis une activité : elle termine le week-end.</p><div class="activities" id="trial-weekend">'
      + WEEKEND_ACTIVITIES.map((activity, index) => {
        // The scores are shown as they will be on Monday, after the weekly decay, like the card of the game
        // In the last week the game ends right after the activity, so there is no decay
        const isLastWeek = state.week >= RULES.SEMESTER_WEEKS;
        const after = statsAfter(state.stats, activity.effects);
        if (!isLastWeek) applyWeeklyDecay(after);
        return '<button class="activity" data-index="' + index + '" style="font-family:inherit;color:#fff;cursor:pointer;border:2px solid transparent;text-align:left"><h4>' + activity.name + "</h4>"
          + activity.effects.map(([stat, value]) => '<div class="line"><span>' + STAT_NAMES[stat] + '</span><span class="' + (value >= 0 ? "gain" : "loss") + '">' + formatEffect(stat, value).split(" ").pop() + "</span></div>").join("")
          + '<div class="activity-note" style="margin-top:6px">' + (isLastWeek ? "Après l'activité :" : "Au début de la semaine prochaine :") + '</div>'
          + '<div class="line"><span>Moral</span><span>' + Math.trunc(mood(state.stats)) + " → " + Math.trunc(mood(after)) + '</span></div><div class="line"><span>Scolarité</span><span>'
          + formatScore(schoolScore(state.stats)) + " → " + formatScore(schoolScore(after)) + '</span></div><div class="activity-note">' + activity.object + "</div></button>";
      }).join("") + "</div>";
  }
  if (trial.phase === "summary") {
    const next = RULES.RENT_FREQUENCY - ((state.week - 1) % RULES.RENT_FREQUENCY);
    stage = '<div class="copy paper" style="max-width:620px;text-align:left"><h3 style="text-align:center">Bilan de la semaine ' + (state.week - 1) + "</h3><ul>"
      + trial.weekLog.map((line) => "<li>" + escapeHtml(line) + "</li>").join("") + "</ul><p>Le temps a fait son œuvre : la moitié des connaissances au-dessus de 40 oubliée, les habitudes qui reviennent vers ×1,00, un peu moins de vie sociale et de loisirs.</p>"
      + "<p>Prochain paiement dans " + next + " semaine" + (next > 1 ? "s" : "") + " : " + formatMoney(monthlyBalance(character, state)) + ".</p>"
      + '<div style="text-align:center"><button class="button small" id="next-week"><span>Semaine suivante</span></button></div></div>';
  }
  if (trial.phase === "end") {
    const texts = {
      victoire: ["Victoire", "Semestre validé : " + formatScore(state.scores[state.scores.length - 1] || 0) + "/20 de scolarité au dernier contrôle", END_CARDS[0].advice],
      loyer: ["Défaite", END_CARDS[1].reason, END_CARDS[1].advice],
      depression: ["Défaite", END_CARDS[2].reason, END_CARDS[2].advice],
      echec: ["Défaite", "Au contrôle de la semaine " + state.week + ", ta scolarité était de " + formatScore(state.scores[state.scores.length - 1] || 0) + "/20 : il fallait au moins " + RULES.PASS_SCORE + "/20", END_CARDS[3].advice],
      oqtf: ["Défaite", END_CARDS[4].reason, END_CARDS[4].advice],
    }[trial.end];
    stage = '<div class="copy paper" style="max-width:640px"><h3 style="color:' + (trial.end === "victoire" ? "var(--green-pen)" : "var(--red-pen)") + ';font-size:34px">' + texts[0] + "</h3><p>" + texts[1]
      + '</p><p class="info">' + escapeHtml(texts[2]) + '</p><button class="button small" id="restart"><span>Rejouer</span></button></div>';
  }

  container.innerHTML = trialHud() + '<div class="trial-layout"><div class="stage">' + stage + '</div><div class="column"><h3>Mes résultats</h3>' + scoresHtml(state.stats)
    + '<p class="soft" style="font-size:12.5px;margin:0">Contrôles réussis : <span class="test-color">' + state.scores.filter(isPassing).length + "</span> · Cours séchés : " + state.skipped
    + '</p><div class="log">' + trial.log.slice(0, 40).map((line) => "<div>" + escapeHtml(line) + "</div>").join("") + "</div></div></div>";

  const board = document.getElementById("trial-board");
  if (board) {
    const choices = trial.phase === "imprevu" ? trial.event.choices : slotChoices(trial.slot, character, state);
    board.onclick = (event) => {
      const card = event.target.closest(".card");
      if (!card || card.classList.contains("locked")) return;
      const choice = choices[Number(card.dataset.index)];
      const slot = trial.phase === "imprevu" ? null : trial.slot;
      openChoiceWindow(choice, character, state, slot, () => {
        if (trial.phase === "imprevu") {
          trial.imprevuSlots = trial.imprevuSlots.filter((index) => index !== slotIndex());
          if (applyTrialChoice(choice, null)) {
            trial.phase = "choice";
            renderTrial();
          }
          return;
        }
        if (applyTrialChoice(choice, slot)) nextTrialMoment();
      });
    };
  }
  const testAction = document.getElementById("test-action");
  if (testAction) {
    testAction.onclick = () => {
      if (trial.score === null) {
        // The test only checks the school score: there is no luck
        trial.score = schoolScore(state.stats);
        state.scores.push(trial.score);
        trial.isTestDone = true;
        trial.hasStarted = true;
        addLog("Contrôle : " + formatScore(trial.score) + "/20, " + (isPassing(trial.score) ? "réussi" : "échec"));
        renderTrial();
      } else if (isPassing(trial.score)) {
        showTrialStep();
      } else {
        endTrial("echec");
      }
    };
  }
  const weekend = document.getElementById("trial-weekend");
  if (weekend) {
    weekend.onclick = (event) => {
      const button = event.target.closest(".activity");
      if (!button) return;
      const activity = WEEKEND_ACTIVITIES[Number(button.dataset.index)];
      state.stats = statsAfter(state.stats, activity.effects);
      addLog("Week-end : " + activity.name);
      if (mood(state.stats) < RULES.DEPRESSION_THRESHOLD) {
        endTrial("depression");
        return;
      }
      finishTrialWeek();
    };
  }
  const nextWeek = document.getElementById("next-week");
  if (nextWeek) nextWeek.onclick = startTrialWeek;
  const restart = document.getElementById("restart");
  if (restart) restart.onclick = () => startTrial(character.id);
}

// Copy of the Friday test, like the game: the score stays hidden ("?/20") until the test is taken,
// then it is written with the stamp "Réussi" or "Échec" under it
function testCopyHtml(score, info, buttonId, buttonText) {
  const isTaken = score !== null;
  const stamp = isTaken ? '<div><div class="grade stamped result ' + (isPassing(score) ? "pass" : "fail") + '">' + (isPassing(score) ? "Réussi" : "Échec") + "</div></div>" : "";
  return '<div class="copy paper"><h3>Contrôle</h3><div class="chance-title">Ta scolarité</div><div><div class="grade chance">' + (isTaken ? formatScore(score) : "?") + "/20</div></div>" + stamp
    + '<p class="info">' + info + '</p><button class="button small" id="' + buttonId + '"><span>' + buttonText + "</span></button></div>";
}

// Text under the copy of the trial: the rule before the test, then what happens next
function testInfo(score, state) {
  if (score === null) return "Il faut au moins " + RULES.PASS_SCORE + "/20 de scolarité pour réussir le contrôle. Sinon, la partie s'arrête.";
  if (!isPassing(score)) return "Il fallait au moins " + RULES.PASS_SCORE + "/20 de scolarité : la partie s'arrête.";
  const left = RULES.SEMESTER_WEEKS - state.week;
  if (left <= 0) return "C'était le dernier contrôle : ton semestre est validé.";
  return "Encore " + left + " contrôle" + (left > 1 ? "s" : "") + " avant la fin du semestre.";
}

// ---------- Compare ----------

function renderCompare(index) {
  const situation = COMPARE_SITUATIONS[index];
  const tabs = document.getElementById("compare-tabs");
  tabs.innerHTML = COMPARE_SITUATIONS.map((item, number) => '<button class="tab ' + (number === index ? "active" : "") + '" data-index="' + number + '">' + item.name + "</button>").join("");
  tabs.onclick = (event) => {
    const button = event.target.closest("button");
    if (button) renderCompare(Number(button.dataset.index));
  };
  document.getElementById("compare-cards").innerHTML = '<p class="soft" style="grid-column:1 / -1;margin:0 0 4px;text-align:center">' + situation.intro + "</p>" + characters.map((character, number) => {
    const [text, tone] = situation.results[character.id];
    return '<div class="compare-card paper ' + tone + '" style="animation-delay:' + number * 0.05 + 's"><div class="who"><img class="pixel" src="' + portrait(character) + '" alt="">' + character.name
      + '</div><div class="verdict">' + escapeHtml(text) + "</div></div>";
  }).join("");
}

function renderStatCompare(key) {
  const options = [...Object.keys(STAT_NAMES), "mood", "school"];
  const names = { ...STAT_NAMES, mood: "Moral", school: "Scolarité" };
  const tabs = document.getElementById("stat-tabs");
  tabs.innerHTML = options.map((option) => '<button class="tab ' + (option === key ? "active" : "") + '" data-key="' + option + '">' + names[option] + "</button>").join("");
  tabs.onclick = (event) => {
    const button = event.target.closest("button");
    if (button) renderStatCompare(button.dataset.key);
  };
  document.getElementById("stat-bars").innerHTML = characters.map((character) => {
    let percent;
    let text;
    let color = "var(--stat-blue)";
    if (key === "mood") {
      const value = mood(character.stats);
      percent = value;
      text = formatAverage(value);
      color = moodColor(value);
    } else if (key === "school") {
      const value = schoolScore(character.stats);
      percent = (value / RULES.MAX_SCORE) * 100;
      text = formatScore(value) + "/20";
      color = schoolColor(value);
    } else {
      percent = barPercent(key, character.stats[key]);
      text = formatStat(key, character.stats[key]);
    }
    const threshold = key === "mood" ? '<div class="threshold" style="left:20%"></div>' : key === "school" ? '<div class="threshold" style="left:50%"></div>' : "";
    return '<div class="score-row" style="margin-bottom:8px"><span class="who"><img class="pixel" src="' + portrait(character) + '" alt="">' + character.name + '</span><div class="bar"><div class="fill" style="width:'
      + percent + "%;background:" + color + '"></div>' + threshold + '</div><span class="value" style="color:' + color + '">' + text + "</span></div>";
  }).join("");
}

function variantLabel(variant, view) {
  const labels = {
    HAS_LONG_COMMUTE: "trajet", IS_LEARNING_FRENCH: "langue", IS_FAMILY_ABROAD: "famille au loin",
    LIVES_WITH_PARENTS: "chez ses parents", HAS_CROUS_SCHOLARSHIP: "CROUS", HAS_WORK_LIMIT: "hors UE",
    LIVES_IN_HOST_FAMILY: "famille d'accueil",
  };
  return variant.name ? view.name : labels[variant.condition] || "variante";
}

function renderMatrix() {
  const table = document.getElementById("choice-matrix");
  let html = "<thead><tr><th>Choix</th>" + characters.map((character) => "<th>" + character.name + "</th>").join("") + "</tr></thead><tbody>";
  for (const choice of dayChoices) {
    const moment = choice.morning && choice.evening ? "matin et soir" : choice.morning ? "matin" : "soir";
    html += "<tr><td>" + escapeHtml(choice.name) + ' <span class="soft">(' + moment + ")</span></td>";
    for (const character of characters) {
      const state = newState(character);
      const missing = (choice.conditions || []).find((condition) => condition !== "CAN_WORK_MORE" && !isMet(condition, character, state));
      if (missing) {
        html += '<td class="no">⛔ ' + escapeHtml(missingReason(missing, character).replace(/\.$/, "")) + "</td>";
        continue;
      }
      // A choice of the evening only, removed for this character: the online file that the parents send
      if (!choice.morning && (choice.eveningHiddenConditions || []).some((condition) => isMet(condition, character, state))) {
        html += '<td class="no">⛔ ' + (choice.permitStep === 1 ? "fait par ses parents" : "pas pour lui") + "</td>";
        continue;
      }
      const view = viewChoice(choice, character, state);
      const isShown = isPersonalVariant(view.variant);
      let text = isShown ? "🔁 " + escapeHtml(variantLabel(view.variant, view)) : "✅";
      if (choice.category === "Travail" && character.nationality === 2) text += " · 3/sem.";
      if (choice.permitStep === 1) text += " · " + permitFileEvenings(character) + " soir" + (permitFileEvenings(character) > 1 ? "s" : "");
      if (choice.permitStep === 2) text += " · après le dossier";
      if (choice.evening && (choice.eveningHiddenConditions || []).some((condition) => isMet(condition, character, state))) text += " · matin seulement";
      html += '<td class="' + (isShown ? "variant" : "yes") + '" title="' + escapeHtml(view.explanation) + '">' + text + "</td>";
    }
    html += "</tr>";
  }
  table.innerHTML = html + "</tbody>";
}

// ---------- School score and mood calculators ----------

const calculator = { knowledge: 55, methodology: 1, attendance: 1.2, score: null };
const moodValues = { social: 50, leisure: 30, sleep: 0.9 };

function sliderHtml(group, stat, value, min, max, step) {
  return '<div class="slider-row"><span>' + STAT_NAMES[stat] + '</span><input type="range" data-group="' + group + '" data-stat="' + stat + '" min="' + min + '" max="' + max + '" step="' + step
    + '" value="' + value + '"><span class="value" id="' + group + "-" + stat + '">' + formatStat(stat, value) + "</span></div>";
}

function renderCalculators() {
  const presets = characters.map((character) => '<button class="tab" data-preset="' + character.id + '">' + character.name + "</button>").join("");
  document.getElementById("test-sliders").innerHTML = '<div class="tabs">' + presets + "</div>"
    + SCHOOL_STATS.map((stat) => (isMultiplier(stat) ? sliderHtml("test", stat, calculator[stat], 0.5, 2, 0.05) : sliderHtml("test", stat, calculator[stat], 0, 100, 1))).join("");
  document.getElementById("mood-sliders").innerHTML = MOOD_STATS.map((stat) => (isMultiplier(stat) ? sliderHtml("mood", stat, moodValues[stat], 0.5, 2, 0.05) : sliderHtml("mood", stat, moodValues[stat], 0, 100, 1))).join("");
  // Knowledge needed for 10/20, for each mean of the methodology and the attendance
  document.getElementById("pass-scale").innerHTML = [0.8, 0.9, 1, 1.1, 1.2, 1.3, 1.4, 1.5].map((multiplier) => {
    const needed = (RULES.PASS_SCORE * RULES.KNOWLEDGE_PER_POINT) / multiplier;
    return '<div style="background:hsl(' + clamp((multiplier - 0.8) / 0.7, 0, 1) * 120 + ',65%,60%)">×' + multiplier.toFixed(1).replace(".", ",") + "<br>" + Math.ceil(needed) + "</div>";
  }).join("");
  document.getElementById("controle").addEventListener("input", (event) => {
    const input = event.target;
    if (input.type !== "range") return;
    const values = input.dataset.group === "test" ? calculator : moodValues;
    values[input.dataset.stat] = Number(input.value);
    document.getElementById(input.dataset.group + "-" + input.dataset.stat).textContent = formatStat(input.dataset.stat, Number(input.value));
    calculator.score = null;
    updateCalculators();
  });
  document.getElementById("test-sliders").addEventListener("click", (event) => {
    const preset = event.target.closest("[data-preset]");
    if (preset) {
      const stats = characterById(Number(preset.dataset.preset)).stats;
      for (const stat of SCHOOL_STATS) {
        calculator[stat] = stats[stat];
        document.querySelector('[data-group="test"][data-stat="' + stat + '"]').value = stats[stat];
        document.getElementById("test-" + stat).textContent = formatStat(stat, stats[stat]);
      }
      calculator.score = null;
      updateCalculators();
    }
  });
  updateCalculators();
}

function updateCalculators() {
  const stats = calculator;
  const work = (stats.methodology + stats.attendance) / 2;
  const score = schoolScore(stats);
  document.getElementById("test-formula").innerHTML = "Travail = moyenne de " + formatStat("methodology", stats.methodology) + " et " + formatStat("attendance", stats.attendance) + " = <span class=\"tip\">×"
    + work.toFixed(2).replace(".", ",") + "</span><br>Scolarité = connaissances " + stats.knowledge + " × travail ÷ 5 = <span class=\"tip\">" + formatScore(score) + "/20</span><br>"
    + (isPassing(score) ? '<span class="gain">Contrôle réussi : il faut au moins ' + RULES.PASS_SCORE + "/20.</span>" : '<span class="loss">Échec scolaire : il faut au moins ' + RULES.PASS_SCORE + "/20.</span>");
  const isTaken = calculator.score !== null;
  const info = isTaken ? (isPassing(score) ? "Rien n'est tiré au hasard : avec ces stats, le contrôle est toujours réussi." : "Rien n'est tiré au hasard : avec ces stats, la partie s'arrête.")
    : "Il faut au moins " + RULES.PASS_SCORE + "/20 de scolarité pour réussir le contrôle. Sinon, la partie s'arrête.";
  // The copy of the page is already a paper: only its content is written in it
  document.getElementById("test-copy").innerHTML = testCopyHtml(calculator.score, info, "calculator-test", isTaken ? "Cacher la note" : "Passer le contrôle")
    .replace(/^<div class="copy paper">/, "").replace(/<\/div>$/, "");
  document.getElementById("calculator-test").onclick = () => {
    calculator.score = isTaken ? null : score;
    updateCalculators();
  };
  const value = mood(moodValues);
  document.getElementById("mood-result").innerHTML = '<div class="score-row main"><span>Moral</span><div class="bar"><div class="fill" style="width:' + value + "%;background:" + moodColor(value)
    + '"></div><div class="threshold" style="left:20%"></div></div><span class="value" style="color:' + moodColor(value) + '">' + Math.trunc(value) + ' <span class="limit">/ ' + RULES.MAX_MOOD + "</span></span></div>";
  document.getElementById("mood-text").innerHTML = "(" + moodValues.social + " + " + moodValues.leisure + ") ÷ 2 × " + formatStat("sleep", moodValues.sleep) + " = " + formatAverage(value) + " · "
    + (value < 20 ? '<span class="loss">Dépression : la partie s\'arrête.</span>' : value < 30 ? '<span style="color:var(--stat-orange)">Fragile : tout près du seuil.</span>' : '<span class="gain">Ça tient.</span>');
}

// ---------- Imprévus ----------

function eventOptionHtml(choice) {
  let cost = "";
  if (choice.money) cost = '<span class="loss" style="color:var(--red-pen)">' + formatMoney(choice.money) + "</span>";
  if (choice.item) cost = '<span style="color:var(--cat-cours)">Objet : ' + escapeHtml(choice.item) + (choice.usedUp ? " (consommé)" : "") + "</span>";
  const effects = choice.effects.map(([stat, value]) => formatEffect(stat, value)).join(", ");
  return '<div class="event-option"><strong>' + escapeHtml(choice.name) + "</strong>" + (cost || '<span style="color:var(--red-pen)">' + effects + "</span>") + '<div style="margin-top:4px;color:var(--soft-ink)">'
    + escapeHtml(choice.description) + "</div></div>";
}

function drawEvent() {
  const event = GAME_DATA.events[randomInt(GAME_DATA.events.length)];
  document.getElementById("event-card").innerHTML = '<div class="event-card paper"><h3>' + escapeHtml(event.title) + "</h3><p>" + escapeHtml(event.description) + '</p><div class="event-options">'
    + event.choices.map(eventOptionHtml).join("") + "</div></div>";
}

function renderEventList(filter) {
  const tabs = document.getElementById("event-tabs");
  const filters = { all: "Les 32 imprévus", money: "Payer (15)", item: "Avec un objet (17)" };
  tabs.innerHTML = Object.keys(filters).map((key) => '<button class="tab ' + (key === filter ? "active" : "") + '" data-filter="' + key + '">' + filters[key] + "</button>").join("");
  tabs.onclick = (event) => {
    const button = event.target.closest("button");
    if (button) renderEventList(button.dataset.filter);
  };
  const events = GAME_DATA.events.filter((event) => filter === "all" || (filter === "item") === Boolean(event.choices[0].item));
  document.getElementById("event-list").innerHTML = events.map((event) => {
    const [first, second] = event.choices;
    const answer = first.item ? "Objet : " + first.item + (first.usedUp ? " (consommé)" : "") : formatMoney(first.money);
    return '<div class="item-line"><b>' + escapeHtml(event.title) + '</b><span class="tip">' + escapeHtml(answer) + '</span> ou <span class="loss">' + second.effects.map(([stat, value]) => formatEffect(stat, value)).join(", ") + "</span></div>";
  }).join("");
}

// ---------- Week-end, shop, residence permit, ends ----------

function renderActivities() {
  // One line per activity: its object in the bedroom and its effects
  document.getElementById("activities").innerHTML = WEEKEND_ACTIVITIES.map((activity) => '<div class="activity"><h4>' + activity.name + ' <span class="activity-note">' + activity.object + "</span></h4>"
    + activity.effects.map(([stat, value]) => STAT_NAMES[stat] + ' <span class="' + (value >= 0 ? "gain" : "loss") + '">' + formatEffect(stat, value).split(" ").pop() + "</span>").join(" · ") + "</div>").join("");
}

function renderShop(filter) {
  const tabs = document.getElementById("shop-tabs");
  const filters = { all: "Les 27 objets", events: "Utiles en imprévu", subscription: "Abonnement" };
  tabs.innerHTML = Object.keys(filters).map((key) => '<button class="tab ' + (key === filter ? "active" : "") + '" data-filter="' + key + '">' + filters[key] + "</button>").join("");
  tabs.onclick = (event) => {
    const button = event.target.closest("button");
    if (button) renderShop(button.dataset.filter);
  };
  const usedIn = {};
  for (const event of GAME_DATA.events) {
    if (event.choices[0].item) (usedIn[event.choices[0].item] = usedIn[event.choices[0].item] || []).push(event.title);
  }
  const items = GAME_DATA.items.filter((item) => filter === "all" || (filter === "events" && usedIn[item.name]) || (filter === "subscription" && item.monthly > 0));
  document.getElementById("shop").innerHTML = items.map((item) => '<div class="shop-item"><img src="' + item.icon + '" alt=""><div class="item-name">' + escapeHtml(item.name) + '</div><div class="item-price">'
    + item.price.toLocaleString("fr-FR") + " €" + (item.monthly ? " + " + item.monthly + " € / 4 sem." : "") + "</div><div>" + (item.effects.map(([stat, value]) => formatEffect(stat, value)).join("<br>") || "Aucun bonus")
    + "</div>" + (usedIn[item.name] ? '<div class="item-event">' + usedIn[item.name].join(", ") + "</div>" : "") + "</div>").join("");
}

function renderPermit() {
  const rows = characters.filter((character) => character.permitWeek > 0).sort((first, second) => first.permitWeek - second.permitWeek).map((character) => {
    let cells = "";
    for (let week = 1; week <= RULES.SEMESTER_WEEKS; week += 1) {
      let content = "S" + week;
      let type = "";
      const fileWeek = character.permitFileByParentsWeek > 0 ? character.permitFileByParentsWeek : character.permitWeek - 1;
      if (week === fileWeek) { type = "file"; content = character.permitFileByParentsWeek > 0 ? "parents" : "dossier"; }
      if (week === character.permitWeek) { type = "deadline"; content = "préf."; }
      if (week > character.permitWeek) type = "after";
      cells += '<div class="' + type + '" style="' + (type ? "" : "color:var(--soft-text)") + '">' + content + "</div>";
    }
    return '<div class="permit-row"><div class="who"><img class="pixel" src="' + portrait(character) + '" alt="">' + character.name + '</div><div class="permit-weeks">' + cells
      + '</div></div><p class="soft" style="margin:-12px 0 24px 146px;font-size:12.5px">' + (character.permitFileByParentsWeek > 0
        ? "Ses parents envoient le dossier en semaine " + character.permitFileByParentsWeek + " : préfecture un matin entre la semaine " + (character.permitFileByParentsWeek + RULES.PERMIT_DELAY_WEEKS) + " et la semaine " + character.permitWeek + ".</p>"
        : (character.isLearningFrench ? "Deux soirs de dossier en français. " : "Un soir de dossier. ")
          + "Au plus tard : dossier fini en semaine " + (character.permitWeek - 1) + ", préfecture un matin de la semaine " + character.permitWeek + ".</p>");
  });
  document.getElementById("permit-timeline").innerHTML = rows.join("");
}

function renderEnds() {
  document.getElementById("ends").innerHTML = END_CARDS.map((card) => '<div class="end"><div class="end-inner"><div class="end-face end-front ' + (card.still ? "still" : "")
    + '" style="background-image:url(assets/backgrounds/' + card.background + '.png)"><div class="end-banner paper-wide"><div class="result ' + (card.isWin ? "win" : "lose") + '">' + card.title
    + '</div><div class="reason-text">' + escapeHtml(card.reason) + '</div></div><span class="flip-hint">Retourner ↻</span></div><div class="end-face end-back"><h4>' + (card.isWin ? "Félicitations !" : "Conseil pour la prochaine fois")
    + "</h4><p>" + escapeHtml(card.advice) + '</p><p class="soft">Quand : ' + escapeHtml(card.when) + "</p></div></div></div>").join("");
  document.getElementById("ends").addEventListener("click", (event) => {
    const card = event.target.closest(".end");
    if (card) card.classList.toggle("flipped");
  });
}

// ---------- Start ----------

setupBackground();
renderProfiles();
renderWeek(0);
renderSemester(4);
renderThumbs();
selectCharacter(1);
requestAnimationFrame(animateIdle);
renderCompare(0);
renderStatCompare("knowledge");
renderMatrix();
renderCalculators();
document.getElementById("draw-event").addEventListener("click", drawEvent);
drawEvent();
renderEventList("all");
renderActivities();
renderShop("all");
renderPermit();
renderEnds();
document.addEventListener("keydown", (event) => {
  if (event.key === "Escape") document.getElementById("modal").classList.remove("open");
});
