import SwiftUI

struct SpriteCreditsView: View {
    @Binding var isPresented: Bool
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("Crediti Sprite")
                    .font(.title2)
                    .fontWeight(.bold)
                Text(
"""
Sprites by: Johannes Sjölund (wulax), Michael Whitlock (bigbeargames), Matthew Krohn (makrohn), Nila122, David Conway Jr. (JaidynReiman), Carlo Enrico Victoria (Nemisys), Thane Brimhall (pennomi), laetissima, bluecarrot16, Luke Mehl, Benjamin K. Smith (BenCreating), MuffinElZangano, Durrani, kheftel, Stephen Challener (Redshrike), William.Thompsonj, Marcel van de Steeg (MadMarcel), TheraHedwig, Evert, Pierre Vigier (pvigier), Eliza Wyatt (ElizaWy), Johannes Sjölund (wulax), Sander Frenken (castelonia), dalonedrau, Lanea Zimmerman (Sharm), Manuel Riecke (MrBeast), Barbara Riviera, Joe White, Mandi Paugh, Shaun Williams, Daniel Eddeland (daneeklu), Emilio J. Sanchez-Sierra, drjamgo, gr3yh47, tskaufma, Fabzy, Yamilian, Skorpio, kheftel, Tuomo Untinen (reemax), Tracy, thecilekli, LordNeo, Stafford McIntyre, PlatForge project, DCSS authors, DarkwallLKE, Charles Sanchez (CharlesGabriel), Radomir Dopieralski, macmanmatty, Cobra Hubbard (BlueVortexGames), Inboxninja, kcilds/Rocetti/Eredah, Napsio (Vitruvian Studio), The Foreman, AntumDeluge

Sprites contributed as part of the Liberated Pixel Cup project from OpenGameArt.org:
http://opengameart.org/content/lpc-collection

License: Creative Commons Attribution-ShareAlike 3.0 (CC-BY-SA 3.0)
http://creativecommons.org/licenses/by-sa/3.0/
"""
                )
                .font(.footnote)
                .foregroundColor(.secondary)
                .padding(.top)
                Button("Chiudi") {
                    isPresented = false
                }
                .padding(.top, 20)
                .buttonStyle(PrimaryButtonStyle())
            }
            .padding()
        }
    }
}
