@Builder
export function ToiletBuilder(){
  Toilet();
}

@Component
struct Toilet {
  pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Text("我是厕所")
        .fontSize(30)
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }
}