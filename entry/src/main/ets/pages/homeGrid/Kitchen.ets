@Builder
export function KitchenBuilder(){
  Kitchen();
}

@Component
struct Kitchen {
  pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Text("我是厨房")
        .fontSize(30)
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }
}