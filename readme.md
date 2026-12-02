# Peace And Skin

<details open>
<summary><strong>Sommaire</strong></summary>

<ul>
  <li>1. <a href="#présentation">Présentation</a></li>

  <li>
    <details>
      <summary>2. <a href="#prérequis">Prérequis</a></summary>
      <ul>
        <li><a href="#1-pack-de-ressources">1. Pack de ressources</a></li>
        <li><a href="#2-objets-textures">2. Objets textures</a></li>
        <li><a href="#3-initialisation">3. Initialisation</a></li>
      </ul>
    </details>
  </li>

  <li>
    <details>
      <summary>3. <a href="#utilisation-joueur">Utilisation (joueur)</a></summary>
      <ul>
        <li><a href="#1-cas-de-refus">1. Cas de refus</a></li>
      </ul>
    </details>
  </li>

  <li>
    <details>
      <summary>4. <a href="#fonctionnement">Fonctionnement</a></summary>
      <ul>
        <li><a href="#1-vue-densemble">1. Vue d'ensemble</a></li>
        <li><a href="#2-point-dentrée">2. Point d'entrée</a></li>
        <li><a href="#3-gestion-des-entrées-du-joueur">3. Gestion des entrées du joueur</a></li>
        <li><a href="#4-données-temporaires">4. Données temporaires</a></li>
        <li><a href="#5-dialogues">5. Dialogues</a></li>
        <li><a href="#6-application">6. Application</a></li>
        <li><a href="#7-affichage-du-nom-dans-laperçu">7. Affichage du nom dans l'aperçu</a></li>
        <li><a href="#1-couleurs">1. Couleurs</a></li>
      </ul>
    </details>
  </li>

  <li>
    <details>
      <summary>5. <a href="#texture">Texture</a></summary>
      <ul>
        <li>
          <details>
            <summary><a href="#1-format-dune-texture">1. Format d'une texture</a></summary>
            <ul>
              <li><a href="#11-correction-de-textures">1.1. Correction de textures</a></li>
            </ul>
          </details>
        </li>
        <li>
          <details>
            <summary><a href="#2-ajouter-une-nouvelle-texture">2. Ajouter une nouvelle texture</a></summary>
            <ul>
              <li><a href="#21-créer-litem">2.1. Créer l'item</a></li>
              <li><a href="#22-ajouter-le-modèle-dans-le-resource-pack">2.2. Ajouter le modèle dans le resource pack</a></li>
              <li>
                <details>
                  <summary><a href="#23-vérifier-la-compatibilité">2.3. Vérifier la compatibilité</a></summary>
                  <ul>
                    <li><a href="#231-définir-les-objets-compatibles">2.3.1. Définir les objets compatibles</a></li>
                    <li><a href="#232-définir-le-prédicat-de-compatibilité">2.3.2. Définir le prédicat de compatibilité</a></li>
                    <li><a href="#233-brancher-le-prédicat">2.3.3. Brancher le prédicat</a></li>
                  </ul>
                </details>
              </li>
              <li><a href="#24-ajouter-la-texture-dans-la-liste-des-textures">2.4. Ajouter la texture dans la liste des textures</a></li>
              <li>
                <details>
                  <summary><a href="#25-tester">2.5. Tester</a></summary>
                  <ul>
                    <li><a href="#fonctions-de-test">Fonctions de test</a></li>
                  </ul>
                </details>
              </li>
            </ul>
          </details>
        </li>
      </ul>
    </details>
  </li>

  <li>6. <a href="#charte-graphique">Charte graphique</a></li>

  <li>
    <details>
      <summary>7. <a href="#maintenance">Maintenance</a></summary>
      <ul>
        <li><a href="#1-structure-du-datapack">1. Structure du datapack</a></li>
      </ul>
    </details>
  </li>

  <li>
    <details>
      <summary>8. <a href="#idées-dajout--fonctionnalités">Idées d'ajout / fonctionnalités</a></summary>
      <ul>
        <li><a href="#textures">Textures</a></li>
        <li><a href="#robustesse">Robustesse</a></li>
        <li><a href="#storage">Storage</a></li>
      </ul>
    </details>
  </li>
</ul>

</details>


---

## Présentation

| | |
|---|---|
| **Auteur** | Vico08lv |
| **Version Minecraft** | 26.3 |

Le datapack *PeaceAndSkin* a été réalisé pour le serveur Minecraft [PeaceAndCube](https://peaceandcube.fr/). Il permet aux joueurs d'appliquer une **texture customisée** (obtenue lors d'un événement) sur un objet.

Une texture customisée est un objet obtenu lors d'un événement, permettant de changer le *custom_model_data* d'un autre objet. Lors d'une application de texture :
- La texture est **consommée** à l'application.
- L'objet **ne peut plus recevoir** de nouvelle texture.
- Une ligne de lore indiquant la texture est ajoutée à l'objet.
## Prérequis

### 1. Pack de ressources

Un pack de ressources contenant des modèles associés aux valeurs de `custom_model_data` des textures.

Exemple : [Resource PaC](https://peaceandcube.fr/wp-content/uploads/2026/11/Resource-PaC_26-11-01.zip)

### 2. Objets textures

Objets textures respectant le format décrit dans [Format d'une texture](#format-dune-texture). Voir l'étape 1 de [Ajouter une nouvelle texture](#ajouter-une-nouvelle-texture) pour un exemple de commande `/give`.

### 3. Initialisation

1. Exécuter la fonction `peaceandskin:init` pour initialiser le scoreboard.
2. Exécuter la fonction `peaceandskin:spawn_npc` pour faire apparaître le mannequin *PeaceAndSkin*.
## Utilisation (joueur)

1. Placer l'objet à personnaliser en **main principale**.
2. Placer la texture en **main secondaire**.
3. Ouvrir le menu *PeaceAndSkin* en **cliquant sur le mannequin**.
4. Cliquer sur **Appliquer une texture**, puis confirmer dans le dialogue d'aperçu.
### 1. Cas de refus

L'application d'une texture n'est pas valide dans les cas suivants :

- Pas de texture en main secondaire
- Pas d'objet en main principale
- Stack différent de 1 (texture et/ou objet)
- Texture incompatible avec l'objet
- Objet déjà texturé
## Fonctionnement

Les chemins de fichiers de cette section sont relatifs à `data/peaceandskin/`.

### 1. Vue d'ensemble

```text
Clic sur le mannequin
  -> menu (dialog)
  -> bouton "Appliquer une texture"
  -> trigger / advancement
  -> vérifications
  -> aperçu (dialogue de confirmation)
  -> application (item modify de l'objet en main principale) + consommation de la texture
```

> Réaliser un flowchart

### 2. Point d'entrée

Clic sur le mannequin englobé par une entité `interaction` (tag `peaceandskin`), détecté par l'advancement `peaceandskin:interract_npc`, puis appel de la fonction `menu` pour ouvrir le menu.

### 3. Gestion des entrées du joueur

Utilisation d'un objectif en mode `trigger` pour la gestion des entrées du joueur dans les dialogues.

| Élément | Rôle |
|---|---|
| Objectif `peaceandskin_trigger` | Gestion des entrées du joueur |
| Advancement `peaceandskin:trigger` | Détection des changements de score `peaceandskin_trigger` |
| Fonction `peaceandskin:handle_trigger` | Gestion des valeurs de score |

### 4. Données temporaires

Stockage temporaire créé pour l'affichage d'items dans le menu.

| Stockage | Contenu |
|---|---|
| `peaceandskin` `mainhand` | Objet cible |
| `peaceandskin` `offhand` | Texture |
| `peaceandskin` `result` | Objet final |
| `peaceandskin` `item_name`, `skin_name` | Aperçu du nom des objets |

### 5. Dialogues

Dialogues utilisés :

| Fichier | Rôle |
|---|---|
| `dialog/menu.json` | Menu principal |
| `dialog/informations.json` | Explications pour le joueur |
| `dialog/liste_textures.json` | Liste des textures et de leur origine |
| `function/apply_preview` | Aperçu texture / objet / résultat avant confirmation |

### 6. Application

L'application de la texture se fait par des item modifiers :

| Item Modifier | Rôle |
|---|---|
| `item_modifier/copy_tags` | Ajoute les tags de la texture à l'objet |
| `item_modifier/copy_model` | Copie le `custom_model_data` de la texture sur l'objet |
| `item_modifier/copy_lore` | Ajoute l'avant-dernière ligne de lore de la texture sur l'objet |
| `item_modifier/apply_texture` | Séquence qui appelle les trois |

### 7. Affichage du nom dans l'aperçu

Construction de `item_name` (nom custom, nom par défaut, couleur de rareté, cas particuliers), géré par les fichiers situé dans `function/item_name/`.

## Texture

### 1. Format d'une texture

Une texture est un item respectant les règles suivantes :

| Élément | Règle |
|---|---|
| Item | Aucun type d'item imposé\* |
| `custom_data.Tags` | Doit contenir `texture_customisee`, ainsi qu'un tag propre à la texture (facultatif) |
| `custom_model_data.floats[0]` | Valeur du modèle associé dans le resource pack |
| Lore | 1. L'avant-dernière ligne\*\* doit respecter le format `Texture customisée : Nom`. Il est recommandé d'utiliser `italic: true` et `bold: false` pour conserver une présentation cohérente.<br>2. Une ligne de lore qui indique les objets sur lesquels la texture est applicable.<br>3. Une ligne de lore qui indique que l'objet est une texture. |

\* Il est conseillé d'utiliser un item qui s'utilise rarement dans des crafts, et qui ne peut pas se poser ou s'utiliser avec un clic.

\*\* Le format de lore pour le *PeaceAndSkin* a été pensé pour les textures proposées sur le serveur PeaceAndCube. La dernière ligne est réservée à l'indication de l'origine de la texture, généralement le nom de l'événement.

#### 1.1. Correction de textures

Lors du processus d'application de texture, la fonction `peaceandskin:fix_texture/detect_broken_texture` vient détecter et corriger des textures qui ont été mal définies lors de leur distribution sur le serveur. Les erreurs peuvent être des `Tags` mal renseignés, des oublis concernant la ligne de `Lore`... Ces correctifs doivent être définis au cas par cas.

### 2. Ajouter une nouvelle texture

Les chemins de cette section partent de la racine du datapack (`data/peaceandskin/...`). L'étape 2 fait exception : ses chemins sont ceux du resource pack (`assets/...`).

#### 2.1. Créer l'item

Exemple simple en utilisant le format ci-dessus :

```mcfunction
give @p flower_banner_pattern[
    custom_model_data={
        floats:[822.0f]
    },
    lore=[
        {"text":"Cet objet est une texture customisée"},
        {"text":"Applicable sur : épée en diamant, épée en netherite"},
        {"text":"Texture customisée : Pagaie"},
        {"text":"Loterie du Hippie"}
    ],
    custom_data={
        Tags:["texture_customisee","loterie_pagaie"]
    }
] 1
```

#### 2.2. Ajouter le modèle dans le resource pack

1. Texture : placer l'image dans `assets/<namespace>/textures/<nom_texture>/`.
2. Modèle : créer le modèle dans `assets/<namespace>/models/<nom_texture>/` et lui associer la texture en utilisant son identifiant de ressource (`<namespace>:item/<nom_texture>`).
3. Définition de l'item : modifier `assets/minecraft/items/<item>.json` pour ajouter une entrée de modèle conditionnelle basée sur le `custom_model_data`.

#### 2.3. Vérifier la compatibilité

##### 2.3.1. Définir les objets compatibles

Création d'un fichier tag `tags/item/<nom_texture>.json` qui liste les objets sur lesquels la texture peut être utilisée.

**Fichier :** `tags/item/loterie/pagaie.json`

```json
{
    "values": [
        "minecraft:diamond_sword",
        "minecraft:netherite_sword"
    ]
}
```

##### 2.3.2. Définir le prédicat de compatibilité

Définition d'un prédicat pour vérifier que le joueur tient bien en main secondaire une texture et un objet compatible en main principale :

**Fichier :** `predicate/loterie/pagaie.json`

```json
{
  "type": "minecraft:entity_properties",
  "entity": "this",
  "predicate": {
    "equipment": {
      "mainhand": {
        "items": "#peaceandskin:loterie/pagaie"
      },
      "offhand": {
        "items": [
          "minecraft:flower_banner_pattern"
        ],
        "predicates": {
          "minecraft:custom_data": "{Tags:[\"texture_customisee\",\"loterie_pagaie\"]}"
        }
      }
    }
  }
}
```

##### 2.3.3. Brancher le prédicat

Ajout d'une ligne qui teste le prédicat et retourne 1 dans le cas où le test est réussi.

**Fichier :** `function/handle_compatibility.mcfunction`

```mcfunction
<...>

# TEXTURE PAGAIE - LOTERIE ETE 2022
execute as @s if predicate peaceandskin:loterie/pagaie run return 1

<...>

# Si rien n'est compatible
return 0
```

#### 2.4. Ajouter la texture dans la liste des textures

Ajouter dans le dialog `dialog/liste_textures.json` l'item texture ainsi que son origine.

#### 2.5. Tester

##### Fonctions de test

Fonction permettant de vérifier les conditions d'application en fonction des objets tenus par le joueur et d'afficher dans le chat le résultat de chaque vérification.

## Charte graphique

### 1. Couleurs

| Usage | Couleur |
|---|---|
| Couleurs des textes | ` #B99AD7 #7BAA8E #BFE4C8 ` |


## Maintenance

### 1. Structure du datapack

```text
data/                       
└── peaceandskin/           
    ├── advancement/        
    ├── dialog/             
    ├── function/           
    │   ├── error/          # Messages d'erreur
    │   ├── fix_texture/    # Fonctions relatives aux correctifs de textures
    │   ├── item_name/      # Fichiers relatifs à l'affichage du nom de l'objet
    │   ├── test/           # Fichiers de test
    │   └── ...             
    ├── item_modifier/      
    │   └── fix_texture/    # Fichiers relatifs aux correctifs de textures
    ├── predicate/       
    └── tags/               
        └── item/           
```



## Idées d'ajout / fonctionnalités
 
Liste d'idées **non implémentées**.
 
### Textures
 
- **Ligne de lore indépendante de la texture** : identifier la texture dans le datapack et ajouter une ligne de lore associée, au lieu de copier l'avant-dernière ligne de la texture.

### Robustesse
 
- **Fonction de debug** : donner ou remplacer l'objet en main depuis le storage `result` pour tester sans passer par le flux complet.
- **Fonctions de test** : test de compatibilité sans appliquer la texture, avec affichage dans le chat du jeu.

### Storage

- **Espace de données propre à chaque joueur** :
  - le storage `peaceandskin` est actuellement partagé par tous les joueurs. Le risque de conflit est faible, mais deux joueurs qui utilisent le système en même temps pourraient écraser leurs données respectives. Remplacer ce storage unique par un espace de données par joueur.
    ```mcfunction
    # Copie de l'item texture dans le storage du joueur
    $data modify storage peaceandskin players[{uuid:$(uuid)}].offhand set from entity @s equipment.offhand
    ```
  - création d'un historique d'application de textures pour chaque joueur :
    ```mcfunction
    # Création de l'espace de stockage pour un joueur
    $execute unless data storage peaceandskin players[{uuid:$(uuid)}] run data modify storage peaceandskin players append value {uuid:$(uuid)}

    # Création d'une liste des applications de texture passées
    ...
    ```