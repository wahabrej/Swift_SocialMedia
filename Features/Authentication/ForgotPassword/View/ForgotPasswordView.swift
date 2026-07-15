import SwiftUI

struct ForgotPasswordView: View {
    
    @EnvironmentObject private var router : AuthRouter
    @State private var emailorPhone : String = ""
    
    var body : some View {
        ZStack{
            RadialGradient(
                colors:[
                    
                    Color(red : 0.35, green : 0.45, blue : 0.75),
                    Color(red : 0.20, green : 0.29, blue : 0.50)
                ],
                center: .top,
                startRadius: 40,
                endRadius: 520
            )
            .ignoresSafeArea(
                
            )
            VStack(spacing : 0){
                Spacer().frame(height: 60)
                Text("Facebook")
                    .font(.system(size: 40,weight: .bold))
                    .foregroundColor(Color.white)
                    .shadow(color : .black.opacity(0.15),radius: 1,x: 0,y: 1)
                Spacer().frame(height: 28)
                
                
                Text(
                    "Find Your Account"
                ).font(.system(size: 20,weight: .bold))
                    .foregroundColor(.white)
                    Spacer().frame(height: 10)
                Text("Please enter your email address or mobile number to search for account").font(.system(size: 14)).foregroundColor(Color.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal,32)
                Spacer().frame(height: 24)
                
                TextField(
                    "",text: $emailorPhone,prompt: Text("Email or Phone Number"))
                        .foregroundColor(.gray)
                                            .padding(.horizontal, 14)
                                            .frame(height: 46)
                                            .background(Color.white)
                                            .cornerRadius(4)
                                            .padding(.horizontal, 20)
                                            .keyboardType(.emailAddress)
                                            .textInputAutocapitalization(.never)
                                        Spacer().frame(height: 20)
                
                Button{
                    //Design only  -- no action wired
                }label: {
                    Text("Search")
                        .font(.system(size: 17,weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 46)
                        .background(Color(red:0.16,green : 0.24,blue :0.47))
                        .cornerRadius(4)
                }
                .padding(.horizontal, 20)
                Spacer().frame(height: 20)
                
                Button{
                    router.pop()
                }label: {
                    Text("Back to Logn")
                        .font(.system(size: 14,weight: .medium))
                        .foregroundColor(Color.white)
                        .underline()
                }
                Spacer()
                Button{
                    router.push(.signUp)
                }label: {
                    Text("Not on Facebook? Sign Up")
                        .font(Font.system(size: 14,weight: .medium))
                        .foregroundStyle(Color.white)
                        .underline()
                }
                
                VStack{
                    
                    Spacer().frame(height: 20)
                    
                    Button{
                        
                    }label: {
                        Image(systemName: "questionmark", )
                            .font(.system(size: 14,weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 28, height:28)
                            .background(Color.white.opacity(0.25))
                            .clipShape(Circle())
                            
                    }
                    .padding(.trailing, 16)
                    .padding(.bottom,24)
                }

                        
                
                
            }
        }
        
        
        
    }
    
}

#Preview {
    ForgotPasswordView()
}
