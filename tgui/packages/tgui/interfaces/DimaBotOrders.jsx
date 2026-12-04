import { useBackend } from '../backend';
import { Box, Button, Stack } from '../components';
import { Window } from '../layouts';

export const DimaBotOrders = () => {
  const { act, data } = useBackend();
  return (
    <Window width={320} height={440} theme="hackerman">
      <Window.Content scrollable>
        <Box mb={1} bold>{data.bot_name}</Box>
        <Stack vertical>
          {(data.commands || []).map((command) => (
            <Stack.Item key={command.id}>
              <Button fluid onClick={() => act('order', { order: command.id })}>
                {command.label}
              </Button>
            </Stack.Item>
          ))}
          <Stack.Item mt={1}>
            <Button fluid icon="times" color="bad" onClick={() => act('close')}>
              Закрыть
            </Button>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
