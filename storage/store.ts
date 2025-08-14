import AsyncStorage from '@react-native-async-storage/async-storage';
import { SharedItem } from '../types/shared';

const STORAGE_KEY = 'shared_items';

export const saveItem = async (item: SharedItem) => {
  const current = await getItems();
  const updated = [item, ...current];
  await AsyncStorage.setItem(STORAGE_KEY, JSON.stringify(updated));
};

export const getItems = async (): Promise<SharedItem[]> => {
  const stored = await AsyncStorage.getItem(STORAGE_KEY);
  return stored ? JSON.parse(stored) : [];
};

export const clearItems = async () => {
  await AsyncStorage.removeItem(STORAGE_KEY);
};