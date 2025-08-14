import { useLocalSearchParams } from 'expo-router';
import { useEffect, useState } from 'react';
import { Linking, Text, View } from 'react-native';
import { getItems } from '../storage/store';
import { SharedItem } from '../types/shared';

export default function DetailScreen() {
  const { id } = useLocalSearchParams();
  const [item, setItem] = useState<SharedItem | null>(null);

  useEffect(() => {
    const load = async () => {
      const all = await getItems();
      setItem(all.find((i) => i.id === id) || null);
    };
    load();
  }, [id]);

  if (!item) return <Text>Not found</Text>;

  return (
    <View style={{ padding: 20 }}>
      <Text style={{ fontSize: 20, fontWeight: 'bold' }}>{item.title}</Text>
      <Text style={{ marginVertical: 8 }}>{item.timestamp}</Text>
      <Text
        style={{ color: 'blue' }}
        onPress={() => Linking.openURL(item.url)}
      >
        {item.url}
      </Text>
    </View>
  );
}
