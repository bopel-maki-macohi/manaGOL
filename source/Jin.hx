import flixel.FlxSprite;

class Jin extends FlxSprite
{
	public static final SIZE:Int = 10;

	public var state(default, null):JinState;

	public function new(?startingState:JinState)
	{
		super();

		makeGraphic(Jin.SIZE, Jin.SIZE);

		setState(startingState ?? ALIVE);
	}

	public function setState(state:JinState)
	{
		visible = true;

		switch (state)
		{
			case ALIVE:
				color = 0xFFFFFFFF;

			case DEAD:
				visible = false;
		}

		this.state = state;
	}
}
