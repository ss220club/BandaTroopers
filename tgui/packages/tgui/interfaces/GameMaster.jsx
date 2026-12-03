import { useBackend, useLocalState } from '../backend';
import {
  Box,
  Button,
  Collapsible,
  Divider,
  Dropdown,
  Section,
  Slider,
  Stack,
  Tabs,
} from '../components';
import { Window } from '../layouts';

export const GameMaster = (props, context) => {
  const [tab, setTab] = useLocalState('dimaBotTab', 'gm');
  const { data, act } = useBackend();

  return (
    <Window width={400} height={500}>
      <Window.Content scrollable>
        <Tabs>
          <Tabs.Tab selected={tab === 'gm'} onClick={() => setTab('gm')}>
            Game Master
          </Tabs.Tab>
          <Tabs.Tab selected={tab === 'dima'} onClick={() => setTab('dima')}>
            Dima’s Bot
          </Tabs.Tab>
        </Tabs>
        {tab === 'dima' ? (
          <DimaBotPanel />
        ) : (
          <Stack direction="column" grow>
            <GameMasterSpawningPanel />

            <GameMasterBehaviorPanel />

            <GameMasterObjectivePanel />

            <GameMasterMissionHubPanel />

            <GameMasterCommunicationPanel />

            <GameMasterRecordPanel />
          </Stack>
        )}
      </Window.Content>
    </Window>
  );
};
export const GameMasterMissionHubPanel = (props, context) => {
  const { data, act } = useBackend();

  return (
    <Section title="Штаб операций и снабжения">
      <Stack vertical>
        <Stack.Item>
          Текущая операция: {data.current_hub_mission || 'не выбрана'}
        </Stack.Item>
        <Stack.Item>
          <Box color="label" mb={0.5}>Торговец: квартирмейстер</Box>
          <Button onClick={() => act('place_hub_trader')}>
            Разместить торговца
          </Button>
          <Button onClick={() => act('place_hub_stash')}>
            Разместить общий склад группы
          </Button>
          <Button onClick={() => act('place_hub_mission_console')}>
            Разместить консоль операций
          </Button>
          <Button onClick={() => act('queue_hub_mission')}>
            Добавить операцию
          </Button>
        </Stack.Item>
        <Stack.Item>
          <Box color="label">
            Нажмите кнопку размещения, затем выберите клетку на карте.
          </Box>
        </Stack.Item>
        {(data.mission_queue || []).map((mission_id, index) => (
          <Stack.Item key={`${mission_id}-${index}`}>
            {index + 1}. {mission_id}
            <Button
              color="bad"
              onClick={() => act('remove_hub_mission', { mission_id })}
            >
              Удалить
            </Button>
          </Stack.Item>
        ))}
        <Stack.Item mt={1}>
          <Section title="Общий склад группы">
            {(data.group_stash_stock || []).map((entry) => (
              <Stack key={entry.type} align="center">
                <Stack.Item grow>{entry.name}</Stack.Item>
                <Stack.Item>
                  Доступно: {entry.count}{entry.total_worth ? ` · $${entry.total_worth}` : ''}
                </Stack.Item>
                <Stack.Item>
                  <Button
                    color="good"
                    onClick={() => act('issue_group_stash_item', { item_type: entry.type })}>
                    Выдать группе
                  </Button>
                </Stack.Item>
              </Stack>
            ))}
            {!data.group_stash_stock?.length && (
              <Box color="label">Общий склад пуст.</Box>
            )}
          </Section>
        </Stack.Item>
      </Stack>
    </Section>
  );
};

export const GameMasterSpawningPanel = (props, context) => {
  const { data, act } = useBackend();

  return (
    <Section title="Spawning">
      <Stack direction="column">
        <Stack.Item>
          <Button onClick={() => act('open_human_squad_spawner')}>
            Human Squads (including IASF)
          </Button>
        </Stack.Item>
        <Stack.Item>
          <Stack>
            <Stack.Item>
              <Button.Input
                ml={1}
                minWidth={3.5}
                minHeight={1.5}
                currentValue={data.xeno_spawn_count}
                onCommit={(e, value) => {
                  act('set_xeno_spawns', { value });
                }}
              >
                {data.xeno_spawn_count}
              </Button.Input>
            </Stack.Item>
            <Stack.Item>
              <Dropdown
                options={data.spawnable_xenos}
                selected={data.selected_xeno}
                onSelected={(new_xeno) => {
                  act('set_selected_xeno', { new_xeno });
                }}
                menuWidth="10rem"
                width="10rem"
              />
            </Stack.Item>
            <Stack.Item>
              <Dropdown
                options={data.spawnable_hives}
                selected={data.selected_hive}
                onSelected={(new_hive) => {
                  act('set_selected_hive', { new_hive });
                }}
              />
            </Stack.Item>
          </Stack>
        </Stack.Item>
        <Stack.Item>
          <Stack>
            <Stack.Item>
              <Button.Checkbox
                checked={data.spawn_ai}
                onClick={() => {
                  act('xeno_spawn_ai_toggle');
                }}
              >
                AI
              </Button.Checkbox>
            </Stack.Item>
            <Stack.Item>
              <Button
                selected={data.spawn_click_intercept}
                onClick={() => {
                  act('toggle_click_spawn');
                }}
              >
                Click Spawn
              </Button>
            </Stack.Item>
          </Stack>
        </Stack.Item>
        <Stack.Item>
          <Stack>
            <Stack.Item>
              <Button
                onClick={() => {
                  act('delete_all_xenos');
                }}
              >
                Delete all xenos
              </Button>
            </Stack.Item>
            <Stack.Item>
              <Button
                onClick={() => {
                  act('delete_xenos_in_view');
                }}
              >
                Delete viewed xenos
              </Button>
            </Stack.Item>
          </Stack>
        </Stack.Item>
      </Stack>
    </Section>
  );
};

export const GameMasterBehaviorPanel = (props, context) => {
  const { data, act } = useBackend();

  return (
    <Section title="Special Behaviors">
      <Stack direction="column">
        <Stack.Item>
          <Dropdown
            ml={1}
            options={data.selectable_behaviors}
            selected={data.selected_behavior}
            onSelected={(new_behavior) => {
              act('set_selected_behavior', { new_behavior });
            }}
          />
        </Stack.Item>
        <Stack.Item>
          <Button
            selected={data.behavior_click_intercept}
            onClick={() => {
              act('toggle_click_behavior');
            }}
          >
            Click Behavior
          </Button>
        </Stack.Item>
      </Stack>
    </Section>
  );
};

export const GameMasterObjectivePanel = (props, context) => {
  const { data, act } = useBackend();

  return (
    <Section title="Objective" mb={1}>
      <Stack direction="column">
        <Stack.Item>
          <Button
            ml={1}
            selected={data.objective_click_intercept}
            onClick={() => {
              act('toggle_click_objective');
            }}
          >
            Click Objective
          </Button>
        </Stack.Item>
        {data.game_master_objectives && (
          <Stack.Item>
            <Collapsible title="Objectives">
              <Stack vertical>
                {data.game_master_objectives.map((val) => {
                  if (val) {
                    return (
                      <Stack.Item key={val.object_name}>
                        <Divider />
                        <Stack>
                          <Stack.Item align="center">
                            <Button
                              onClick={() => {
                                act('jump_to', { val });
                              }}
                            >
                              {val.object_name}
                            </Button>
                          </Stack.Item>
                          <Stack.Item>
                            <Button
                              color="bad"
                              onClick={() => {
                                act('remove_objective', { val });
                              }}
                            >
                              X
                            </Button>
                          </Stack.Item>
                          <Stack.Item grow pl={1} py={0.25} fontSize="12px">
                            {val.objective_info}
                          </Stack.Item>
                        </Stack>
                      </Stack.Item>
                    );
                  }
                })}
                <Divider />
              </Stack>
            </Collapsible>
          </Stack.Item>
        )}
      </Stack>
    </Section>
  );
};

export const GameMasterCommunicationPanel = (props, context) => {
  const { data, act } = useBackend();

  return (
    <Section title="Communication">
      <Stack direction="column">
        <Stack.Item>
          <Button
            ml={1}
            onClick={() => {
              act('use_game_master_phone');
            }}
          >
            Game Master Phone
          </Button>
        </Stack.Item>
        <Stack.Item mt={1}>Radio Clarity</Stack.Item>
        <Stack.Item>
          <Slider
            maxValue={100}
            minValue={0}
            value={data.radio_clarity}
            stepPixelSize={3}
            suppressFlicker={2500}
            onChange={(e, clarity) => {
              act('set_radio_clarity', { clarity });
            }}
          />
        </Stack.Item>
        <Stack.Item>
          <Box fontFamily="monospace">{`"${data.radio_clarity_example}"`}</Box>
        </Stack.Item>
      </Stack>
    </Section>
  );
};

export const GameMasterRecordPanel = (props, context) => {
  const { data, act } = useBackend();

  return (
    <Section title="Records">
      <Stack.Item>
        <Button
          ml={1}
          selected={data.record_create_click_intercept}
          onClick={() => {
            act('toggle_click_record_creation');
          }}
        >
          Create record for person on click
        </Button>
      </Stack.Item>
    </Section>
  );
};

// SS220 EDIT - START: modular player-commanded bots.
const DimaBotPanel = (props, context) => {
  const { data, act } = useBackend();
  return (
    <Section title="Боты Димы — USCM">
      <Stack vertical>
        {[
          ['rifleman', 'Стрелок'],
          ['medic', 'Медик'],
          ['technician', 'Техник'],
        ].map(([role, label]) => (
          <Stack.Item key={role}>
            <Button
              selected={data.dima_bot_role === role}
              onClick={() => act('select_dima_bot', { role })}
            >
              {label}
            </Button>
          </Stack.Item>
        ))}
        <Stack.Item>
          <Button
            icon="crosshairs"
            selected={data.dima_bot_click_spawn}
            onClick={() => act('place_dima_bot')}
          >
            Разместить на карте
          </Button>
        </Stack.Item>
        <Stack.Item>
          ЛКМ по свободной клетке — создать. ПКМ — отменить.
        </Stack.Item>
        <Stack.Item>
          Игрок указывает на бота и нажимает Y. Нужен Leadership 1 и прямая
          видимость командира.
        </Stack.Item>
        <Stack.Item>
          Приказы: следовать, стоять, охранять 5 тайлов; лечение у медика,
          оборона у техника.
        </Stack.Item>
        <Stack.Item>
          <Section title="Готовые пресеты">
            <Button onClick={() => act('dima_choose_preset')}>Выбрать пресет</Button>
            <Button onClick={() => act('dima_default_equipment')}>По роли</Button>
          </Section>
        </Stack.Item>
        <Stack.Item>
          <Section title="Собственные комплекты — между раундами">
            <Button onClick={() => act('dima_save_custom')}>Сохранить с бота</Button>
            <Button onClick={() => act('dima_choose_custom')}>Выбрать</Button>
            <Button color="bad" onClick={() => act('dima_delete_custom')}>Удалить</Button>
          </Section>
        </Stack.Item>
        <Stack.Item>Комплект: {data.dima_equipment_name || 'По роли'}</Stack.Item>
        <Stack.Item>Активных ботов: {data.dima_bot_count}</Stack.Item>
      </Stack>
    </Section>
  );
};
// SS220 EDIT - END
