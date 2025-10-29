@Builder
export function BalconyBuilder(){
  Balcony();
}

@Component
struct Balcony {
  pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Text("我是阳台")
        .fontSize(30)
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }
}