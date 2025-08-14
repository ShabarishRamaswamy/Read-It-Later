import { useRouter } from 'expo-router';
import { Pressable, Text } from 'react-native';
import { SharedItem } from '../types/shared';

export default function Card({ item }: { item: SharedItem }) {
  const router = useRouter();

  return (
    <Pressable
      onPress={() => router.push(`/detail/${item.id}`)}
      style={{
        padding: 16,
        margin: 10,
        backgroundColor: '#fff',
        borderRadius: 12,
        shadowColor: '#000',
        shadowOpacity: 0.1,
        shadowOffset: { width: 0, height: 4 },
        elevation: 3,
      }}
    >
      <Text style={{ fontSize: 16, fontWeight: 'bold' }}>{item.title}</Text>
      <Text style={{ color: '#666', marginTop: 4 }}>{item.timestamp}</Text>
    </Pressable>
  );
}
