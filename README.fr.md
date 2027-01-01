<img src="docs/icon.png" width="96" alt="">

# SuperDD

Une app Mac qui range le dossier Téléchargements, ou n'importe quel autre dossier, aux bons endroits : Images, Vidéos, Documents, ou votre Google Drive ou OneDrive. Elle range quand vous cliquez, ou toute seule à la fréquence de votre choix.

**À prix libre, dès 0 € :** [choisissez votre prix et téléchargez SuperDD](https://liliancode.fr/superdd). L'app est la même à tous les prix. Vous l'[activez](#activation) sur ce site, même à 0 €.

*[Read in English](README.md)*

![La liste des fichiers à ranger, groupés par destination](docs/screenshot.fr.png)

## Ce qu'elle fait

- **Elle montre tout avant de déplacer quoi que ce soit.** Les fichiers sont groupés par destination. Décochez ceux qui doivent rester.
- **Elle suit des règles que vous modifiez.** Type de fichier, extension, mots du nom, site d'origine, ancienneté. Une règle peut déplacer, mettre à la corbeille ou laisser en place, et créer un sous-dossier par mois ou par année.
- **Elle envoie vers votre drive.** Google Drive, OneDrive, iCloud Drive, Dropbox et Box sont détectés dès que leur app Mac est installée.
- **Elle travaille seule si vous le voulez.** Dès qu'un fichier arrive, toutes les quelques heures, tous les jours ou toutes les semaines. Un rangement manqué pendant la veille se fait au réveil du Mac.
- **Tout s'annule,** en bloc ou fichier par fichier, même plusieurs jours après.
- **Elle reste dans la barre des menus** quand sa fenêtre est fermée.

Déposez des fichiers ou un dossier dans la fenêtre pour les ranger une seule fois, sans surveiller le dossier.

## Sécurité

- Aucun fichier n'est jamais écrasé. Si le nom est pris, le nouveau reçoit un numéro, comme dans le Finder.
- Les téléchargements en cours et les fichiers modifiés à l'instant sont ignorés.
- D'un disque à l'autre, l'original n'est retiré qu'une fois sa copie complète.
- Si un drive est déconnecté, les fichiers restent où ils sont.
- Les sous-dossiers ne sont jamais ouverts, et les dossiers système sont refusés.
- Après la modification d'une règle, le rangement automatique attend 30 secondes.

Vos fichiers ne quittent votre Mac que par l'app de votre propre drive. Ni compte, ni statistiques, ni code réseau : l'[activation](#activation) passe par votre navigateur.

## Installation

Il faut macOS 26 ou plus récent. SuperDD n'est pas validé par Apple, qui exige pour cela un compte développeur payant. Selon la façon de l'installer, macOS bloque la première ouverture : voir [plus bas](#si-macos-bloque-superdd).

| | Première ouverture |
| --- | --- |
| [Image disque](#image-disque) | Bloquée une fois |
| [Homebrew](#homebrew) | Bloquée une fois |
| [Une commande](#une-commande) | Directe, mais macOS peut avertir au moment de coller |

Quelle que soit la façon choisie, SuperDD s'[active](#activation) ensuite de la même manière.

### Image disque

Téléchargez [**SuperDD.dmg**](https://github.com/liliansev/superdd/releases/latest/download/SuperDD.dmg), ouvrez-le, puis glissez SuperDD dans Applications.

### Homebrew

```bash
brew tap liliansev/superdd https://github.com/liliansev/superdd
brew install --cask liliansev/superdd/superdd
```

### Une commande

```bash
curl -fsSL https://raw.githubusercontent.com/liliansev/superdd/main/script/install.sh | bash
```

Elle télécharge la même image disque, vérifie qu'elle est arrivée intacte et copie l'app dans Applications. Elle s'adresse à ceux qui utilisent déjà le Terminal : si vous l'ouvrez rarement, macOS peut afficher un avertissement au moment de coller. Vous pouvez [lire le script](script/install.sh) avant. Relancez-la pour mettre à jour.

### Si macOS bloque SuperDD

1. Ouvrez SuperDD, puis cliquez sur **Terminé** dans l'avertissement, pas sur **Placer dans la corbeille**.
2. Allez dans **Réglages Système > Confidentialité et sécurité** et descendez jusqu'à **Sécurité**.
3. Cliquez sur **Ouvrir quand même** à côté de SuperDD, puis confirmez avec votre mot de passe.

macOS demande ensuite l'accès à Téléchargements, puis à votre drive au premier fichier envoyé. Il peut le redemander après une mise à jour.

## Activation

SuperDD fonctionne en entier pendant 7 jours. Pour continuer à ranger ensuite, activez-le :

1. Cliquez sur **Activer SuperDD**. Votre navigateur s'ouvre sur [liliancode.fr](https://liliancode.fr/superdd), et SuperDD affiche un champ pour la clé.
2. Si vous y avez déjà choisi votre prix, il n'y a rien d'autre à faire. Sinon, choisissez-le, 0 € compris. À 0 €, il n'y a ni compte à créer ni e-mail à donner.
3. SuperDD s'ouvre, activé. Si le navigateur ne l'ouvre pas, copiez la clé affichée et collez-la dans ce champ. Si vous avez déjà une clé, cliquez sur **J'ai déjà une clé…** dans les réglages.

La clé vaut pour un seul Mac et n'expire pas. Sur un autre Mac, recommencez : 0 € y est aussi possible. Le site reçoit un code calculé à partir de l'identifiant de votre Mac, pas l'identifiant lui-même, et ne garde ni ce code ni la clé. L'app vérifie la clé sans connexion.

Après 7 jours sans activation, SuperDD ne lance plus de rangement. L'historique, **Remettre** et **Annuler** continuent de fonctionner.

## Connecter un drive

1. Installez [Google Drive](https://www.google.com/drive/download/) ou [OneDrive](https://www.microsoft.com/microsoft-365/onedrive/download) et connectez-vous.
2. Ouvrez **Drives** dans SuperDD.
3. Cliquez sur **Tout envoyer ici…**, ou choisissez le drive dans une seule règle.

SuperDD écrit dans le disque virtuel créé par ces apps, qui se chargent de l'envoi. Il ne voit jamais votre mot de passe.

## Signaler un problème

[Ouvrez une issue](https://github.com/liliansev/superdd/issues) en précisant la version de macOS et celle de SuperDD.

## Licence

SuperDD 0.2.0 est publié sous [licence MIT](LICENSE).
