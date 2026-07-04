package;

import flixel.FlxG;
import flixel.FlxState;

class PlayState extends FlxState
{
	public var jins:Array<JinData> = [];

	public var drawJin:Jin;
	public var userJin:Jin;

	override public function create()
	{
		super.create();

		drawJin = new Jin();
		userJin = new Jin();

		userJin.alpha = 0.5;
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		if (FlxG.mouse.justPressed)
		{
			jins.push({
				x: 9,
				y: 0,
				state: userJin.state
			});
		}
	}

	override function draw()
	{
		super.draw();

		if (drawJin != null)
		{
			drawJin.cameras = cameras;

			for (jin in jins)
			{
				if (jin == null)
				{
					jins.remove(jin);
					continue;
				}

				drawJin.setPosition(jin.x, jin.y);
				drawJin.setState(jin.state);
				drawJin.draw();
			}
		}

		if (userJin != null)
		{
			userJin.cameras = cameras;

			userJin.setPosition(FlxG.mouse.x - (userJin.width / 2), FlxG.mouse.y - (userJin.height / 2));
			userJin.draw();
		}
	}
}
