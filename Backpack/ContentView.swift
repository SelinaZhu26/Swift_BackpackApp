//
//  ContentView.swift
//  Backpack
//
//  Created by BMCC Lab Guest on 4/21/26.
//

import SwiftUI


// random comment
struct ContentView: View {



    private var availableSupplies: [String] = ["✏️", "📏", "📚", "✂️"]

    

    @State private var suppliesInBackpack: [String] = []

   

    var body: some View {

        VStack {

            Text("Tap a school supply \n to add it to your backpack!")

                .font(.title)

                .multilineTextAlignment(.center)

                .padding()



            

            if suppliesInBackpack.count == 4 {
                Text("Yay! All items are packed!")

            } else {

            // --------------------------------------

           

                

                HStack(spacing: 20) {

                    ForEach(availableSupplies, id: \.self) { supply in

                        Text(supply)

                            .font(.system(size: 60))

                            .onTapGesture {

                                if suppliesInBackpack.count < 4 {

                                    suppliesInBackpack.append(supply)

                                }

                            }

                    }

                }

                .padding()

                

                

                

            } // CLOSING

            



            

            

            // MARK: - Backpack and supplies

            

            ZStack {

                Image(systemName: "backpack")

                    .resizable()

                    .frame(width: 300, height: 400)

                    .padding()

                    .foregroundColor(.blue)



                // Display each emoji using ForEach

                HStack {

                    ForEach(suppliesInBackpack.indices, id: \.self) { index in

                        Text(suppliesInBackpack[index])

                            .font(.system(size: 40))

                    }

                }

                .offset(y: -80) // Move all emojis higher on the image

            }



            

            // MARK: - BUTTON

            

            Button("Empty Backpack") {

           

                suppliesInBackpack.removeAll()

                

              // ----- BELOW NEEDED TIME PERMITTING ---------

                //  availableSupplies = allSupplies

                

            }

            .padding()

            .background(Color.red)

            .foregroundColor(.white)

            .cornerRadius(10)

        } // END VSTACK

        

        

    }

    

} // END CONTENT VIEW





#Preview {

    ContentView()

}
